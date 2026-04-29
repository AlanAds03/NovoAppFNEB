using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Components.Forms;

namespace Restituicao.Pages.ViewModel
{
    public class ProcessamentoViewModel
    {
        public string CpfPesquisaAprovacao { get; set; }        
        public int? ContratoPesquisaAprovacao { get; set; }

        [Range(1,99999 , ErrorMessage = "A Agência deve ter 5 dígitos") ]
        public int? AgenciaPesquisaAprovacao { get; set; }

        [Range(1,999999999, ErrorMessage = "A Conta deve ter 9 dígitos") ]
        public int? ContaPesquisaAprovacao { get; set; }


        public string CpfPesquisaProcessamento { get; set; }
        
        public int? ContratoPesquisaProcessamento { get; set; }

        [Range(1, 99999, ErrorMessage = "A Agência deve ter 5 dígitos")]
        public int? AgenciaPesquisaProcessamento { get; set; }

        [Range(1, 999999999, ErrorMessage = "A Conta deve ter 9 dígitos")]
        public int? ContaPesquisaProcessamento { get; set; }



        public string CpfPesquisaProntoParaPagamento { get; set; }
        
        public int? ContratoPesquisaProntoParaPagamento { get; set; }

        [Range(1, 99999, ErrorMessage = "A Agência deve ter 5 dígitos")]
        public int? AgenciaPesquisaProntoParaPagamento { get; set; }

        [Range(1, 999999999, ErrorMessage = "A Conta deve ter 9 dígitos")]
        public int? ContaPesquisaProntoParaPagamento { get; set; }




        public string CpfPesquisaAguardandoPagamento { get; set; }
        
        public int? ContratoPesquisaAguardandoPagamento { get; set; }

        [Range(1, 99999, ErrorMessage = "A Agência deve ter 5 dígitos")]
        public int? AgenciaPesquisaAguardandoPagamento { get; set; }

        [Range(1, 999999999, ErrorMessage = "A Conta deve ter 9 dígitos")]
        public int? ContaPesquisaAguardandoPagamento { get; set; }




        public string CpfPesquisaComErro { get; set; }
        
        public int? ContratoPesquisaComErro { get; set; }

        [Range(1, 99999, ErrorMessage = "A Agência deve ter 5 dígitos")]
        public int? AgenciaPesquisaComErro { get; set; }

        [Range(1, 999999999, ErrorMessage = "A Conta deve ter 9 dígitos")]
        public int? ContaPesquisaComErro { get; set; }

    }
}
