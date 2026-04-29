using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Restituicao.Enum
{
    public enum EnumEtapaProcessoCnpj
    {
        [Description("Incluído")]
        Incluido = 1,

        [Description("Pronto para validação (237)")]
        ProntoParaValidacao237 = 2,

        [Description("Conta Débito diferente do informado (237)")]
        ContaDebitoDiferenteInformado237 = 3,

        [Description("Conta Débito não localizado (Outros Bancos)")]
        ContaDebitoNaoLocalizadoOutrosBancos = 4,

        [Description("Pronto para pagamento")]
        ProntoParaPagamento = 5,

        [Description("Reprovado pelo supervisor")]
        ReprovadoPeloSupervisor = 6,

        [Description("Aguardando Retorno pagamento")]
        AguardandoRetornoPagamento = 7,

        [Description("Pagamento realizado com sucesso")]
        PagamentoRealizadoComSucesso = 8,

        [Description("Inconsistência no pagamento")]
        InconsistenciaNoPagamento = 9
    }
}
