using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Restituicao.Model.Configuration
{
    public class RevalidacaoConfiguration : IEntityTypeConfiguration<RevalidacaoModel>
    {
        public void Configure(EntityTypeBuilder<RevalidacaoModel> builder)
        {
            builder.ToTable("ADS_tRevalidacao");

            builder.HasKey(x => x.Id);

            builder.Property(x => x.Id)
                .ValueGeneratedOnAdd(); // identity

            
            builder.Property(x => x.CPf).IsRequired(true);
            builder.Property(x => x.Produto);
            builder.Property(x => x.Garantia);
            builder.Property(x => x.PercentualGarantia);

            builder.Property(x => x.DataVigenciaInicio);
            builder.Property(x => x.DataVigenciaFim);

            // Novos campos
            builder.Property(x => x.NumeroProposta)
                .HasMaxLength(50);

            builder.Property(x => x.Status)
                .HasMaxLength(50)
                .HasDefaultValue("Pendente");

            builder.Property(x => x.DataCadastro);

            builder.Property(x => x.DataAlteracao);

            builder.Property(x => x.Observacao)
                .HasMaxLength(500);

            // Relacionamento com UsuarioModel
            builder.Property(x => x.UsuarioModelUsuarioID);
            builder.HasOne(x => x.Usuario)
                .WithMany()
                .HasForeignKey(x => x.UsuarioModelUsuarioID)
                .OnDelete(DeleteBehavior.SetNull);


        }
    }
}
