using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using Microsoft.EntityFrameworkCore;
using System.Reflection;

namespace Restituicao.Model.Configuration
{
    public class VersaoAppConfiguration : IEntityTypeConfiguration<VersaoAppModel>
    {
        public void Configure(EntityTypeBuilder<VersaoAppModel> builder)
        {
            // Nome da tabela
            builder.ToTable("VersaoApp");


            // configura a chave primaria
            builder.HasKey(p => p.Versao);

            builder.Property(x => x.Versao);

            // Configura propriedade nao nula e tamanho maximo
            builder.Property(x => x.DataImplantacao);
            builder.Property(x => x.CaminhoDiretorio);
            builder.Property(x => x.Obsoleta);

            builder.HasData(
                    new VersaoAppModel { Versao = Assembly.GetExecutingAssembly().GetName().Version.ToString(), DataImplantacao = DateTime.Now, CaminhoDiretorio = "", Obsoleta = false }
                );

            // Configurar relacionamento 1:N
            /*builder.HasOne(p=> p.Ctegory)
                  .WithMany(propa=> propa.Producs)
                  .hasForeignKey(propa => CategoryID)*/

        }

    }
}
