using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlTypes;
using System.Globalization;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Restituicao.Util
{
    public static class ValidacaoExtensions
    {
        public static string RemoverAcentuacao(this string texto)
        {
            if (string.IsNullOrWhiteSpace(texto))
            {
                return texto;
            }

            // normalizaa string para o Form D
            string textoNormalizado = texto.Normalize(NormalizationForm.FormD);

            StringBuilder sb = new StringBuilder();

            foreach (char c in textoNormalizado)
            {
                // verifica se o caractere nao é um sinal de marcacao ( acento / cedilha)
                UnicodeCategory uc = CharUnicodeInfo.GetUnicodeCategory(c);
                if (uc != UnicodeCategory.NonSpacingMark) 
                {
                    sb.Append(c);
                }
            }
            //retorn a string para o FOrm C e limpa os espacos

            return sb.ToString().Normalize(NormalizationForm.FormC);
        }
        public static string CalculoDigito(decimal Conta,
                                   bool bRetornaPe = true)
        {



            int Va_Calc = 0;
            int i = 20;
            int Va_Resto = 0;
            string strCmd;
            int x = 0;

            try
            {
                strCmd = Conta.ToString("00000000000000000000");
                x = 2;

                for (i = 19; i >= 0; i--)
                {
                    if (x > 7)
                    {
                        x = 2;
                    }

                    int digit = (int)char.GetNumericValue(strCmd[i]);

                    Va_Calc = Convert.ToInt32(Va_Calc + (digit * x));
                    x = x + 1;
                }

                Va_Resto = Va_Calc % 11;

                if (Va_Resto == 0)
                {
                    return "0";
                }
                else if (Va_Resto == 1)
                {
                    if (bRetornaPe)
                    {
                        return "P";
                    }
                    else
                    {
                        return "0";
                    }
                }

                return (11 - Va_Resto).ToString();

            }
            catch (Exception ex)
            {
                return "0";
            }

        }

        public static bool IsInteger(this string? val, ref int valorRet)
        {
            int valor = -1;

            if (!int.TryParse(val?.ToString(), out valor))
            {
                return false;
            }

            valorRet = valor;

            return true;
        }

        public static bool IsInteger(this string? val)
        {
            int valor = -1;

            if (!int.TryParse(val?.ToString(), out valor))
            {
                return false;
            }

            return true;
        }

        public static bool IsDecimal(this string? val, ref decimal valorRet)
        {
            decimal valor = -1;

            if (!decimal.TryParse(val?.ToString(), out valor))
            {
                return false;
            }

            valorRet = valor;
            return true;
        }

        public static bool IsDecimal(this string? val)
        {
            decimal valor = -1;

            if (!decimal.TryParse(val?.ToString(), out valor))
            {
                return false;
            }

            return true;
        }

        public static bool IsDate(this string? val, ref DateTime dateRet)
        {
            DateTime data;

            if (!DateTime.TryParse(val?.ToString(), out data))
            {
                return false;
            }
            dateRet = data;
            return true;
        }

        public static bool IsDate(this string? val)
        {
            DateTime data;

            if (!DateTime.TryParse(val?.ToString(), out data))
            {
                return false;
            }
            return true;
        }
    }
}
