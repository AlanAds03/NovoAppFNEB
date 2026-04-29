using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Internal;
using Restituicao.Data;
using Restituicao.Enum;
using Restituicao.Model;
using Restituicao.Pages;
using Restituicao.Services.Interface;
using Restituicao.Util;

namespace Restituicao.Services
{
    public class ProcessamentoService : IProcessamentoService
    {
        private readonly IDbContextFactory<AppDbContext> _contextFactory;        
        public ProcessamentoService(IDbContextFactory<AppDbContext> contextFactory)
        {
            _contextFactory = contextFactory;            
        }
       

    }
}
