using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Restituicao.Model;

namespace Restituicao.Enum
{
    public enum EnumEtapaProcesso
    {
        [Description("Pronto para validação CLIE")]
        ProntoParaValidacao = 1,        
        [Description("Validaçao Trag")]
        ValidacaoTrag = 2,
        [Description("Validaçao Ymat")]
        ValidacaoYmat = 3,                
        [Description("Validação EMPF")]
        ValidacaoEmpf = 4,
        [Description("Com Erro")]
        ComErro = 5,
        [Description("Aguardando aprovação do supervisor")]
        AguardandoAprovacaoAnalista = 6,
        [Description("Reprovado pelo supervisor")]
        ReprovadoPeloAnalista = 7,      
        [Description("Pronto para pagamento/Multipag")]
        ProntoParaPagamentoMultipag = 8,
        [Description("Aguardando retorno do pagamento/Multipag")]
        AguardandoRetornoPagamentoMultipag = 9,
        [Description("Inconsistencia no Pagamento")]
        InconsistenciaPagamento = 10,
        [Description("Pagamento realizado com sucesso")]
        PagamentoRealizadoComSucesso = 11,
        [Description("Devolução Pagamento")]
        InclusaoReversao = 12,
        [Description("Excluído")]
        Excluido = 13,
        [Description("Excluído antes do pagamento ")]
        ExcluidoAntesDoPagamento = 14
    }
}
