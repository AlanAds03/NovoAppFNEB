using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Restituicao.Data;
using Restituicao.Model;
using Restituicao.Services.Interface;

namespace Restituicao.Services
{
    public class UsuarioService : IUsuarioService
    {
        private readonly IDbContextFactory<AppDbContext> _contextFactory;
        public UsuarioService(IDbContextFactory<AppDbContext> contextFactory)
        {
            _contextFactory = contextFactory;
        }

        public List<UsuarioModel> BuscarUsuarios()
        {
            using(var context = _contextFactory.CreateDbContext())
            {
                return context.Usuarios.ToList();
            }
        }

        public List<UsuarioModel> BuscarUsuariosPorSupervisor(int supervisorID)
        {
            using (var context = _contextFactory.CreateDbContext())
            {
                return context.Usuarios
                    .AsNoTracking()
                    .Where(x => x.SupervisorID == supervisorID)
                    .OrderBy(x => x.NomeCompleto)
                    .ToList();
            }
        }

        public async Task<bool> ExcluirUsuario(UsuarioModel model)
        {
            using (var context = _contextFactory.CreateDbContext())
            {
                context.Usuarios.Remove(model);
                await context.SaveChangesAsync();
                return true;
            }
        }

        public async Task<bool> AlterarUsuario(UsuarioModel model)
        {
            using (var context = _contextFactory.CreateDbContext())
            {
                await context.Usuarios.Where(x => x.UsuarioID == model.UsuarioID)
                    .ExecuteUpdateAsync(s => s
                            .SetProperty(p => p.Perfil, model.Perfil)
                            .SetProperty(p=> p.SupervisorID, model.SupervisorID)
                            .SetProperty(p => p.DataAlteracao, DateTime.Now));
                
                return true;
            }
        }
    }
}
