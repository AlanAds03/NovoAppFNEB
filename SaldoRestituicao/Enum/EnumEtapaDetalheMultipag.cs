using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Restituicao.Util.Attributes;


namespace Restituicao.Enum
{
    public enum EnumEtapaDetalheMultipag
    {
        [Description("Registro enviado para o multipag")]
        RegistroEnviadoParaMultipag = 1,

        [Description("Registro incluído no Multipag")]
        RegistroIncluidoParaPagamentoNoMultipag = 2,

        [Description("Pagamento realizado com sucesso")]
        PagamentoRealizadoComsucesso = 3,

        [Description("Pagamento com erro")]
        PagamentoComErro = 4,
    }
}
