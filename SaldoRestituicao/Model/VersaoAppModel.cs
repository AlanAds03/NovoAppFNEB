using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Restituicao.Model
{
    public class VersaoAppModel
    {
        public string? Versao { get; set; }
        public DateTime? DataImplantacao { get; set; }
        public string? CaminhoDiretorio { get; set; }
        public bool Obsoleta { get; set; }


    }
}
