using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Restituicao.Enum
{
    public enum EnumFormaPagamento
    {
        [Description("Conta corrente")]
        ContaCorrente = 1,
        [Description("Pix")]
        Pix = 45,
    }
}
