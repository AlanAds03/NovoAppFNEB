using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Restituicao.Migrations
{
    /// <inheritdoc />
    public partial class tabelainicial : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.EnsureSchema(
                name: "dbo");

            migrationBuilder.CreateTable(
                name: "ADS_tUsuario",
                schema: "dbo",
                columns: table => new
                {
                    UsuarioID = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    Login = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    SupervisorID = table.Column<int>(type: "int", nullable: true),
                    SupervisorTemporarioID = table.Column<int>(type: "int", nullable: true),
                    NomeCompleto = table.Column<string>(type: "nvarchar(300)", maxLength: 300, nullable: false),
                    UsuarioAtivo = table.Column<bool>(type: "bit", nullable: false),
                    DataCadastro = table.Column<DateTime>(type: "datetime2", nullable: false),
                    DataAlteracao = table.Column<DateTime>(type: "datetime2", nullable: false),
                    Perfil = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Email = table.Column<string>(type: "nvarchar(max)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ADS_tUsuario", x => x.UsuarioID);
                });

            migrationBuilder.CreateTable(
                name: "VersaoApp",
                schema: "dbo",
                columns: table => new
                {
                    Versao = table.Column<string>(type: "nvarchar(450)", nullable: false),
                    DataImplantacao = table.Column<DateTime>(type: "datetime2", nullable: true),
                    CaminhoDiretorio = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    Obsoleta = table.Column<bool>(type: "bit", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_VersaoApp", x => x.Versao);
                });

            migrationBuilder.CreateTable(
                name: "ADS_tRevalidacao",
                schema: "dbo",
                columns: table => new
                {
                    Id = table.Column<long>(type: "bigint", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    CPf = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Produto = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Garantia = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    PercentualGarantia = table.Column<decimal>(type: "decimal(18,2)", nullable: false),
                    DataVigenciaInicio = table.Column<DateTime>(type: "datetime2", nullable: false),
                    DataVigenciaFim = table.Column<DateTime>(type: "datetime2", nullable: false),
                    NumeroProposta = table.Column<string>(type: "nvarchar(50)", maxLength: 50, nullable: false),
                    Status = table.Column<string>(type: "nvarchar(50)", maxLength: 50, nullable: false, defaultValue: "Pendente"),
                    DataCadastro = table.Column<DateTime>(type: "datetime2", nullable: false),
                    DataAlteracao = table.Column<DateTime>(type: "datetime2", nullable: true),
                    Observacao = table.Column<string>(type: "nvarchar(500)", maxLength: 500, nullable: true),
                    UsuarioModelUsuarioID = table.Column<int>(type: "int", nullable: true),
                    UsuarioModelUsuarioID1 = table.Column<int>(type: "int", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ADS_tRevalidacao", x => x.Id);
                    table.ForeignKey(
                        name: "FK_ADS_tRevalidacao_ADS_tUsuario_UsuarioModelUsuarioID",
                        column: x => x.UsuarioModelUsuarioID,
                        principalSchema: "dbo",
                        principalTable: "ADS_tUsuario",
                        principalColumn: "UsuarioID",
                        onDelete: ReferentialAction.SetNull);
                    table.ForeignKey(
                        name: "FK_ADS_tRevalidacao_ADS_tUsuario_UsuarioModelUsuarioID1",
                        column: x => x.UsuarioModelUsuarioID1,
                        principalSchema: "dbo",
                        principalTable: "ADS_tUsuario",
                        principalColumn: "UsuarioID");
                });

            migrationBuilder.InsertData(
                schema: "dbo",
                table: "ADS_tUsuario",
                columns: new[] { "UsuarioID", "DataAlteracao", "DataCadastro", "Email", "Login", "NomeCompleto", "Perfil", "SupervisorID", "SupervisorTemporarioID", "UsuarioAtivo" },
                values: new object[] { 1, new DateTime(1, 1, 1, 0, 0, 0, 0, DateTimeKind.Unspecified), new DateTime(2026, 4, 29, 14, 15, 40, 971, DateTimeKind.Local).AddTicks(2638), "alan.a.lima@bradesco.com.br", "m581351", "Alan Aragao Lima", "Admin", null, null, true });

            migrationBuilder.InsertData(
                schema: "dbo",
                table: "VersaoApp",
                columns: new[] { "Versao", "CaminhoDiretorio", "DataImplantacao", "Obsoleta" },
                values: new object[] { "1.0.5.3", "", new DateTime(2026, 4, 29, 14, 15, 40, 971, DateTimeKind.Local).AddTicks(5739), false });

            migrationBuilder.CreateIndex(
                name: "IX_ADS_tRevalidacao_UsuarioModelUsuarioID",
                schema: "dbo",
                table: "ADS_tRevalidacao",
                column: "UsuarioModelUsuarioID");

            migrationBuilder.CreateIndex(
                name: "IX_ADS_tRevalidacao_UsuarioModelUsuarioID1",
                schema: "dbo",
                table: "ADS_tRevalidacao",
                column: "UsuarioModelUsuarioID1");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "ADS_tRevalidacao",
                schema: "dbo");

            migrationBuilder.DropTable(
                name: "VersaoApp",
                schema: "dbo");

            migrationBuilder.DropTable(
                name: "ADS_tUsuario",
                schema: "dbo");
        }
    }
}
