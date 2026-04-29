using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Restituicao.Model.Configuration;
using Restituicao.Pages;

namespace Restituicao.Model
{
    public class UsuarioModel
    {
        public int UsuarioID { get; set; }
        public string Login { get; set; }
        public string Senha { get; set; }
        public int? SupervisorID { get; set; }
        public int? SupervisorTemporarioID { get; set; }                
        public string NomeCompleto { get; set; }
        public bool UsuarioAtivo { get; set; }
        public DateTime DataCadastro { get; set; }

        public DateTime DataAlteracao { get; set; }

        [Required(ErrorMessage = "Obrigatório informar o Perfil")]
        public string Perfil { get; set; }
        public string Email { get; set; }
        public string Token { get; set; }
        

        public ICollection<RevalidacaoModel> Revalidacao { get; set; }
        
        public override string ToString()
        {
            return $"Usuário: {Login} , Nome : {NomeCompleto}";
        }
    }
}

