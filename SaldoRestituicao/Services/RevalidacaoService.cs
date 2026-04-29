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
    public class RevalidacaoService : IRevalidacaoService
    {
        private readonly IDbContextFactory<AppDbContext> _contextFactory;

        public RevalidacaoService(IDbContextFactory<AppDbContext> contextFactory)
        {
            _contextFactory = contextFactory;
        }

        public async Task<List<RevalidacaoModel>> ObterTodos()
        {
            using var context = _contextFactory.CreateDbContext();
            return await context.Revalidacoes
                .AsNoTracking()
                .OrderByDescending(x => x.DataCadastro)
                .ToListAsync();
        }

        public async Task<List<RevalidacaoModel>> Pesquisar(string termo)
        {
            using var context = _contextFactory.CreateDbContext();
            return await context.Revalidacoes
                .AsNoTracking()
                .Where(x =>
                    x.CPf.Contains(termo) ||
                    x.NumeroProposta.Contains(termo) ||
                    x.Produto.Contains(termo) ||
                    x.Status.Contains(termo))
                .OrderByDescending(x => x.DataCadastro)
                .ToListAsync();
        }

        public async Task<RevalidacaoModel?> ObterPorId(long id)
        {
            using var context = _contextFactory.CreateDbContext();
            return await context.Revalidacoes
                .AsNoTracking()
                .FirstOrDefaultAsync(x => x.Id == id);
        }

        public async Task<bool> Inserir(RevalidacaoModel model)
        {
            using var context = _contextFactory.CreateDbContext();
            model.DataCadastro = DateTime.Now;
            model.Status = "Pendente";
            context.Revalidacoes.Add(model);
            await context.SaveChangesAsync();
            return true;
        }

        public async Task<bool> Atualizar(RevalidacaoModel model)
        {
            using var context = _contextFactory.CreateDbContext();
            model.DataAlteracao = DateTime.Now;
            context.Revalidacoes.Update(model);
            await context.SaveChangesAsync();
            return true;
        }

        public async Task<bool> Excluir(long id)
        {
            using var context = _contextFactory.CreateDbContext();
            var registro = await context.Revalidacoes.FindAsync(id);
            if (registro != null)
            {
                context.Revalidacoes.Remove(registro);
                await context.SaveChangesAsync();
                return true;
            }
            return false;
        }

        public async Task<bool> ExcluirEmLote(List<long> ids)
        {
            using var context = _contextFactory.CreateDbContext();
            var registros = await context.Revalidacoes
                .Where(x => ids.Contains(x.Id))
                .ToListAsync();
            context.Revalidacoes.RemoveRange(registros);
            await context.SaveChangesAsync();
            return true;
        }
    }
}
