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
    public class VersaoService : IVersaoService
    {
        private readonly IDbContextFactory<AppDbContext> _contextFactory;
        public VersaoService(IDbContextFactory<AppDbContext> contextFactory)
        {
            _contextFactory = contextFactory;
        }

        public VersaoAppModel? ObterVersaoApp(string version)
        {
            using (var context = _contextFactory.CreateDbContext())
            {
                return context.VersaoApps.Where(x => x.Versao == version).FirstOrDefault();
            }
        }
    }
}
