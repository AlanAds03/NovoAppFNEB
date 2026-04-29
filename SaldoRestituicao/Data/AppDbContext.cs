using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Restituicao.Model;
using Restituicao.Util;

namespace Restituicao.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options):base(options)
        {
            
        }

        public DbSet<RevalidacaoModel> Revalidacoes { get; set; }

        public DbSet<UsuarioModel> Usuarios { get; set; }

        public DbSet<VersaoAppModel> VersaoApps { get; set; }



        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            // 1 chama o metodo base primeiro ( se houver , é boa pratica)
            base.OnModelCreating(modelBuilder);
            var schemaAtivo =  "dbo";

            modelBuilder.HasDefaultSchema(schemaAtivo);
            // ja mapeias todas as classes
            modelBuilder.ApplyConfigurationsFromAssembly(typeof(AppDbContext).Assembly);
           
        }
    }
}
