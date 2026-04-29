using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using Microsoft.AspNetCore.Components.WebView.Wpf;
using Microsoft.Extensions.DependencyInjection;
using Restituicao.Data;
using Restituicao.Services;
using Restituicao.Services.Interface;
using Microsoft.EntityFrameworkCore;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Components.Authorization;
using Restituicao.Util;
using Microsoft.Web.WebView2.Core;
using System.Reflection;
//using Microsoft.AspNetCore.Components.Authorization;

namespace Restituicao
{
    /// <summary>
    /// Interaction logic for MainWindow.xaml
    /// </summary>
    public partial class MainWindow : Window
    {
        private readonly LayoutService _layoutService;

        IProcessamentoService _processamentoService;
        public MainWindow(IProcessamentoService processamentoService)
        {
            InitializeComponent();
            _processamentoService = processamentoService;
            LayoutService.Instance.OnToogleWebView += (show) =>
            {
                if (show)
                {
                    RowBlazor.Height = new GridLength(5 , GridUnitType.Star);
                    RowWebView.Height = new GridLength(5, GridUnitType.Star);
                    webViewAutomacao.Visibility = Visibility.Visible;
                }
                else
                {
                    RowBlazor.Height = new GridLength(1, GridUnitType.Star);
                    RowWebView.Height = new GridLength(0, GridUnitType.Star);
                    webViewAutomacao.Visibility = Visibility.Collapsed;
                }
            };

            blazorWebView.Services = App.ServiceProvider;

            string guid = Guid.NewGuid().ToString();
            string pastaDados = System.IO.Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Restituicao", guid);

            if (!System.IO.Directory.Exists(pastaDados))
            {
                System.IO.Directory.CreateDirectory(pastaDados);
            }

            var environmante =  CoreWebView2Environment.CreateAsync(null,pastaDados).Result;

            webViewAutomacao.EnsureCoreWebView2Async(environmante);

            ControleNavegador.Navegador = webViewAutomacao;

            Title = "Sistema de Restituição - " + @Assembly.GetExecutingAssembly().GetName().Version.ToString();
            

        }

        private async void Window_Closed(object sender, EventArgs e)
        {
            try
            {                

            }
            catch (Exception ex)
            {

            }
        }
    }
}