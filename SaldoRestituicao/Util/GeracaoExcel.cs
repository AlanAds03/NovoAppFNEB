using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Media.Animation;
using ClosedXML.Excel;
using Restituicao.Model;
using Restituicao.Util.Attributes;
using System.ComponentModel;

namespace Restituicao.Util
{
    public static class GeracaoExcel
    {
        private static readonly object lockObject = new object();

        public static byte[] GerarArquivoExcel<T>(List<T> lista)
        {

            return Task.Run(() =>
            {


                lock (lockObject)
                {


                    using (var workbook = new XLWorkbook())
                    {


                        var worksheet = workbook.Worksheets.Add("Relátorio");

                        var propriedades = typeof(T).GetProperties()
                                               .Where( p=> p.GetCustomAttribute<ExcelColumnAttribute>() != null)
                                                .OrderBy(p=> p.GetCustomAttribute<ExcelColumnAttribute>().Order).ToList();

                        var columnInfos = new List<(PropertyInfo Property, ExcelColumnAttribute Attribute, string Header, string Format)>();
                        int columnIndex = 1;
                        //Mapear as proriedades com seus atributos e decifir o nome/formato da coluna 
                        foreach (var prop in propriedades)
                        {
                            var attribute = prop.GetCustomAttribute<ExcelColumnAttribute>();


                            if (attribute == null)
                            {
                                //ignorar 
                                continue;
                            }

                            if (attribute != null && attribute.Ignore)
                            {
                                //ignorar 
                                continue;
                            }
                            //header
                            string header = attribute?.HeaderName ?? prop.Name;
                            //define o nome do cabecalho 
                            string format = attribute?.Format;
                            columnInfos.Add((prop, attribute, header, format));

                            //escrever o cabecalho na linha 1 
                            worksheet.Cell(1, columnIndex).Value = header;
                            columnIndex++;
                        }

                        int rowIndex = 2;

                        foreach (var linha in lista)
                        {
                            columnIndex = 1;

                            foreach (var info in columnInfos)
                            {
                                var value = info.Property.GetValue(linha);


                                if (info.Property.PropertyType == typeof(decimal) || info.Property.PropertyType == typeof(decimal?))
                                {
                                    if (value is decimal decimalValue)
                                    {
                                        worksheet.Cell(rowIndex, columnIndex).Value = decimalValue;
                                    }
                                    else
                                    {
                                        worksheet.Cell(rowIndex, columnIndex).Value = 0M;
                                    }
                                }
                                else if (info.Property.PropertyType == typeof(DateTime) || info.Property.PropertyType == typeof(DateTime?))
                                {

                                    if (value is DateTime dateValue)
                                    {
                                        worksheet.Cell(rowIndex, columnIndex).Value = dateValue;
                                    }
                                    else
                                    {
                                        worksheet.Cell(rowIndex, columnIndex).Value = string.Empty;
                                    }
                                }
                                else
                                {

                                    if (value == null)
                                    {
                                        worksheet.Cell(rowIndex, columnIndex).Value = value?.ToString();
                                    }
                                    else
                                    {
                                        Type type = value.GetType();
                                        FieldInfo fieldInfo = type.GetField(value.ToString());

                                        if (fieldInfo == null)
                                        {
                                            worksheet.Cell(rowIndex, columnIndex).Value = value?.ToString();
                                        }
                                        else
                                        {
                                            var attributes = (DescriptionAttribute)Attribute.GetCustomAttribute(fieldInfo, typeof(DescriptionAttribute));
                                            worksheet.Cell(rowIndex, columnIndex).Value = attributes?.Description ?? value?.ToString();
                                        }
                                    }

                                }

                                //aplica o formato se foi definido
                                if (!string.IsNullOrEmpty(info.Format))
                                {
                                    worksheet.Cell(rowIndex, columnIndex).Style.NumberFormat.Format = info.Format;
                                }

                                columnIndex++;
                            }
                            rowIndex++;
                        }
                        //ajustar a largura
                        worksheet.Columns().AdjustToContents();

                        var stream = new MemoryStream();
                        workbook.SaveAs(stream);
                        return stream.ToArray();


                    }
                }

                return null;
            }).Result;

        }

    }
}
