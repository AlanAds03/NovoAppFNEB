using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Restituicao.Util.Attributes
{
    public class ExcelColumnAttribute : System.Attribute
    {
        public string HeaderName { get; }

        //Opcional : o formato do numero RS #,##0.00 , 'dd/mm/yyyy'
        public string Format { get; }

        public int Order { get; set; } = 99;

        public bool Ignore { get; set; }
        public ExcelColumnAttribute(string headerName, bool ignore = false, string format = "")
        {
            HeaderName = headerName;
            Ignore = ignore;
            Format = format;
        }
    }
}
