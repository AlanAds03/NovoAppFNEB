using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Media.Media3D;
using System.Windows.Navigation;
using System.Windows.Shapes;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Components.Authorization;
using Microsoft.AspNetCore.Components.WebView.Wpf;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Restituicao.Data;
using Restituicao.Services.Interface;
using Restituicao.Services;
using Squirrel;
using DocumentFormat.OpenXml.InkML;
using System.Reflection;
using Restituicao.Pages;


namespace Restituicao
{
    /// <summary>
    /// Interaction logic for MainWindow.xaml
    /// </summary>
    public partial class App : Application
    {
        public static IServiceProvider ServiceProvider { get; private set; }

        protected override async void OnStartup(StartupEventArgs e)
        {
            base.OnStartup(e);
            await Task.Delay(100);
            /*
            // Gerencia eventos de instalacao / desinstalacao / atualizacao 
            using var mgr = new UpdateManager(@"\\SeuServidor\PastaUpdate");
            //verifica se ha novas versoes 

            var newVersion = await mgr.CheckForUpdate();

            if(newVersion != null)
            {
                //baixa a atualizacao
                await mgr.DownloadReleases(newVersion)
            }
            */

            RegistrarDependencia();
            ExecutarScript();

            this.ShutdownMode = ShutdownMode.OnExplicitShutdown;


            this.Resources.Add("services", ServiceProvider);
            bool? loginResult = false;

            #if DEBUG
                        loginResult = true;
            #else
                        var loginWindow = ServiceProvider.GetRequiredService<LoginWIndow>();
                         loginResult = loginWindow.ShowDialog();
            #endif


            


            if (loginResult == true)
            {
                var mainWindow = ServiceProvider.GetRequiredService<MainWindow>();
                this.MainWindow = mainWindow;
                mainWindow.Show();

                this.ShutdownMode = ShutdownMode.OnMainWindowClose;
            }
            else
            {
                this.Shutdown();
            }


        }

        public async void RegistrarDependencia()
        {
            var serviceColletion = new ServiceCollection();
            serviceColletion.AddWpfBlazorWebView();
            serviceColletion.AddBlazorWebViewDeveloperTools();
           
            var connectionString = "Data Source = 192.168.31.204; Initial Catalog = PRECIFICACAO_DEF; user = sa ; pwd = M3lhors3nha; TrustServerCertificate=True";

            //Adicione seus outros servicos
            serviceColletion.AddSingleton<MainWindow>();
            serviceColletion.AddSingleton<LoginWIndow>();
            serviceColletion.AddSingleton<IProcessamentoService, ProcessamentoService>();
            serviceColletion.AddSingleton<IUsuarioService, UsuarioService>();
            serviceColletion.AddSingleton<IVersaoService, VersaoService>();
            serviceColletion.AddSingleton<IRevalidacaoService, RevalidacaoService>();
            serviceColletion.AddSingleton<WebViewAutomacaoService>();
            serviceColletion.AddSingleton<UserService>();
            serviceColletion.AddSingleton<LayoutService>();
            serviceColletion.AddScoped<ThemeService>();
            serviceColletion.AddDbContextFactory<AppDbContext>(options =>
             options.UseSqlServer(connectionString), ServiceLifetime.Scoped);

            serviceColletion.AddAuthorizationCore(options =>
            {
                options.AddPolicy("RequireAdminRole", policy =>
                {
                    //Esta politica verifica explicitamente se a ROle admin esta presente
                    policy.RequireRole("Admin");
                });
            }); // adiciona o nucle do servico de autorizacao

            // registrar o provedor de estado de autenciatao
            serviceColletion.AddScoped<AuthenticationStateProvider, WindowsAuthenticationStateProvider>();
            // registrar o seu claims transformar para mapear o perfio (Role)
            serviceColletion.AddScoped<IClaimsTransformation, AdClaimsTransformer>();

            ServiceProvider = serviceColletion.BuildServiceProvider();

        }

        public async void ExecutarScript()
        {
            try
            {

            
            var scriptVersaoAtualNoBanco = @$"
                    IF NOT EXISTS(SELECT 1 FROM VersaoApp WHERE Versao = '{Assembly.GetExecutingAssembly().GetName().Version.ToString()}')
                        BEGIN
	                        INSERT INTO VersaoApp (Versao, DataImplantacao, CaminhoDiretorio, Obsoleta) VALUES('{Assembly.GetExecutingAssembly().GetName().Version.ToString()}',GETDATE(), '', 0)
                        END
                ";
            using (var scope = ServiceProvider.CreateScope())
            {
                var db = scope.ServiceProvider.GetRequiredService<AppDbContext>();
                await db.Database.ExecuteSqlRawAsync(scriptVersaoAtualNoBanco);
            }
            }
            catch (Exception ex)
            {

            }
        }


        public App()
        {

        }
    }
}