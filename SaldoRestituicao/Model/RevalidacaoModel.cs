using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Net.NetworkInformation;
using System.Text;
using System.Threading.Tasks;
using Restituicao.Enum;
using Restituicao.Model.Configuration;
using Restituicao.Pages;
using Restituicao.Util;
using Restituicao.Util.Attributes;


namespace Restituicao.Model
{
    public class RevalidacaoModel
    {


        public long Id { get; set; }

        [ExcelColumnAttribute(headerName: "CPF", Order = 1)]
        [Required(ErrorMessage = "CPF é obrigatório")]
        public string CPf { get; set; } = "";

        [Required(ErrorMessage = "Produto é obrigatório")]
        public string Produto { get; set; } = "";

        [Required(ErrorMessage = "Garantia é obrigatório")]
        public string Garantia { get; set; } = "";

        [Required(ErrorMessage = "Percentual de Garantia é obrigatório")]
        public decimal? PercentualGarantia { get; set; }
        public DateTime DataVigenciaInicio { get; set;  }
        public DateTime DataVigenciaFim { get; set; }

        /// <summary>
        /// Número da proposta para consulta via WebScraping
        /// </summary>
        public string NumeroProposta { get; set; } = "";

        /// <summary>
        /// Status do registro: Pendente, Processado, Erro
        /// </summary>
        public string Status { get; set; } = "Pendente";

        /// <summary>
        /// Data de cadastro do registro
        /// </summary>
        public DateTime DataCadastro { get; set; } = DateTime.Now;

        /// <summary>
        /// Data da última alteração
        /// </summary>
        public DateTime? DataAlteracao { get; set; }

        /// <summary>
        /// Observações sobre o processamento
        /// </summary>
        public string? Observacao { get; set; }

        // Relacionamento com Usuario
        public int? UsuarioModelUsuarioID { get; set; }
        public UsuarioModel? Usuario { get; set; }


    }
}
