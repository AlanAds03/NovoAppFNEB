using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Restituicao.Enum
{
    public enum EnumPgitEtapa
    {
        [Description("Incluído pronto para inclusão")]
        Incluido = 1,
        [Description("Erro")]
        Erro = 2,
        [Description("Contrato de Conta")]
        ContratoConta = 3, 
        [Description("Inclusao Conta")]
        InclusaoConta = 4,        
        [Description("DevolucaoConta")]
        DevolucaoConta = 5,

    }
}
