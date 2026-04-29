using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using Open3270;

namespace Restituicao.Model.Configuration
{
    public class UsuarioConfiguration : IEntityTypeConfiguration<UsuarioModel>
    {
        public void Configure(EntityTypeBuilder<UsuarioModel> builder)
        {
            // Nome da tabela
            builder.ToTable("ADS_tUsuario");

            // configura a chave primaria
            builder.HasKey(p => p.UsuarioID);

            builder.Property(x => x.UsuarioID)
                .ValueGeneratedOnAdd(); // identity

            // Configura propriedade nao nula e tamanho maximo
            builder.Property(x => x.NomeCompleto)
                .IsRequired()
                .HasMaxLength(300);                        

            builder.Property(x => x.Login);
            builder.Property(x => x.UsuarioAtivo);
            builder.Property(x => x.DataCadastro);
            builder.Property(x => x.DataAlteracao);
            builder.Property(x => x.Perfil);
            builder.Property(x => x.Email);

            //Ignorar
            builder.Ignore(x => x.Senha);
            builder.Ignore(x => x.Token);


            builder.HasData(
                    new UsuarioModel { UsuarioID = 1, DataCadastro = DateTime.Now, NomeCompleto = "Alan Aragao Lima", Login = "m581351", UsuarioAtivo = true, Perfil = "Admin", Email = "alan.a.lima@bradesco.com.br" }
                );

            // Configurar relacionamento 1:N
            /*builder.HasOne(p=> p.Ctegory)
                  .WithMany(propa=> propa.Producs)
                  .hasForeignKey(propa => CategoryID)*/

        }
    }
}
