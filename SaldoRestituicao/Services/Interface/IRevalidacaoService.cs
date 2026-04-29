using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Restituicao.Model;

namespace Restituicao.Services.Interface
{
    public interface IRevalidacaoService
    {
        Task<List<RevalidacaoModel>> ObterTodos();
        Task<List<RevalidacaoModel>> Pesquisar(string termo);
        Task<RevalidacaoModel?> ObterPorId(long id);
        Task<bool> Inserir(RevalidacaoModel model);
        Task<bool> Atualizar(RevalidacaoModel model);
        Task<bool> Excluir(long id);
        Task<bool> ExcluirEmLote(List<long> ids);
    }
}
