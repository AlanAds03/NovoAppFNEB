using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Design;
using Restituicao.Model;
using Restituicao.Util;

namespace Restituicao.Data
{
    public class AppDbContextFactory : IDesignTimeDbContextFactory<AppDbContext>
    {


        public AppDbContext CreateDbContext(string[] args)
        {
            //1 constoi a configuracao 
            //PRODUCAO
            //var connectionString = "Data Source = MZ-VV-BD-124\\MSSQL2017A; Initial Catalog = DbSaldoDesenvHist; user = UserSaldoApp ; pwd = Ak56624d987$22; TrustServerCertificate=True";
            //Homolog
            var connectionString = "Data Source = 192.168.31.204; Initial Catalog = DbSaldoDesenv; user = sa ; pwd = M3lhors3nha; TrustServerCertificate=True";

            var builder = new DbContextOptionsBuilder<AppDbContext>();

            var schemaAtivo = "dbo";
            string nomeMigration = "__EFMigrationsHistory";

            if (schemaAtivo != "dbo")
            {
                nomeMigration = "__EFMigrationsHistoryHomolog";
            }

            builder.UseSqlServer(connectionString, options =>
            {
                options.MigrationsHistoryTable(nomeMigration, schemaAtivo);
                options.EnableRetryOnFailure(maxRetryCount: 5, maxRetryDelay: TimeSpan.FromSeconds(30), errorNumbersToAdd: null);
            });

            return new AppDbContext(builder.Options);

        }


    }
}
