using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Restituicao.Model;

namespace Restituicao.Services.Interface
{
    public interface IUsuarioService
    {
        public List<UsuarioModel> BuscarUsuarios();

        List<UsuarioModel> BuscarUsuariosPorSupervisor(int supervisorID);

        Task<bool> ExcluirUsuario(UsuarioModel model);

        Task<bool> AlterarUsuario(UsuarioModel model);
    }
}
