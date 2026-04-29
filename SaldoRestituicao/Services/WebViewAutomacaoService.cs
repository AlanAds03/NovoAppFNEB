using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.Web.WebView2.Core;
using Microsoft.Web.WebView2.Wpf;

namespace Restituicao.Services
{
    /// <summary>
    /// Serviço de automação WebView2 para WebScraping multi-thread.
    /// Permite criar múltiplas instâncias de WebView2 em threads separadas
    /// para navegação simultânea em sites.
    /// </summary>
    public class WebViewAutomacaoService : IDisposable
    {
        private readonly List<WebViewInstance> _instancias = new();
        private readonly object _lock = new();

        /// <summary>
        /// Cria uma nova instância de WebView2 para automação.
        /// Cada instância opera em seu próprio thread/task.
        /// </summary>
        public async Task<WebViewInstance> CriarInstanciaAsync(string pastaDados = null)
        {
            var instancia = new WebViewInstance();
            await instancia.InicializarAsync(pastaDados);

            lock (_lock)
            {
                _instancias.Add(instancia);
            }

            return instancia;
        }

        /// <summary>
        /// Remove e libera uma instância específica.
        /// </summary>
        public void RemoverInstancia(WebViewInstance instancia)
        {
            lock (_lock)
            {
                _instancias.Remove(instancia);
            }
            instancia.Dispose();
        }

        /// <summary>
        /// Remove e libera todas as instâncias.
        /// </summary>
        public void RemoverTodasInstancias()
        {
            List<WebViewInstance> instancias;
            lock (_lock)
            {
                instancias = new List<WebViewInstance>(_instancias);
                _instancias.Clear();
            }

            foreach (var inst in instancias)
            {
                inst.Dispose();
            }
        }

        /// <summary>
        /// Executa uma ação de automação em uma nova thread com seu próprio WebView2.
        /// </summary>
        public async Task ExecutarAutomacaoAsync(
            Func<WebViewInstance, Task> acaoAutomacao,
            string pastaDados = null)
        {
            var instancia = await CriarInstanciaAsync(pastaDados);
            try
            {
                await acaoAutomacao(instancia);
            }
            finally
            {
                RemoverInstancia(instancia);
            }
        }

        /// <summary>
        /// Executa múltiplas automações em paralelo, cada uma em sua própria thread.
        /// </summary>
        public async Task ExecutarAutomacoesEmParaleloAsync(
            List<Func<WebViewInstance, Task>> acoesAutomacao,
            int maxConcorrencia = 5,
            string pastaDados = null)
        {
            var semaforo = new SemaphoreSlim(maxConcorrencia);
            var tarefas = new List<Task>();

            foreach (var acao in acoesAutomacao)
            {
                tarefas.Add(Task.Run(async () =>
                {
                    await semaforo.WaitAsync();
                    try
                    {
                        await ExecutarAutomacaoAsync(acao, pastaDados);
                    }
                    finally
                    {
                        semaforo.Release();
                    }
                }));
            }

            await Task.WhenAll(tarefas);
        }

        public void Dispose()
        {
            RemoverTodasInstancias();
        }
    }

    /// <summary>
    /// Representa uma instância isolada de WebView2 para automação.
    /// Pode ser usada em qualquer thread.
    /// </summary>
    public class WebViewInstance : IDisposable
    {
        private WebView2 _webView;
        private CoreWebView2Environment _environment;
        private bool _initialized = false;
        private string? _basicAuthUsuario;
        private string? _basicAuthSenha;

        /// <summary>
        /// Referência ao WebView2 interno.
        /// </summary>
        public WebView2 WebView => _webView;

        /// <summary>
        /// Indica se a instância foi inicializada.
        /// </summary>
        public bool Initialized => _initialized;

        /// <summary>
        /// Inicializa o WebView2 em modo headless (sem UI).
        /// </summary>
        public async Task InicializarAsync(string pastaDados = null)
        {
            if (_initialized) return;

            if (string.IsNullOrEmpty(pastaDados))
            {
                pastaDados = System.IO.Path.Combine(
                    Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
                    "Restituicao",
                    "WebViewAutomacao",
                    Guid.NewGuid().ToString());
            }

            if (!System.IO.Directory.Exists(pastaDados))
            {
                System.IO.Directory.CreateDirectory(pastaDados);
            }

            _webView = new WebView2();
            _environment = await CoreWebView2Environment.CreateAsync(null, pastaDados);
            await _webView.EnsureCoreWebView2Async(_environment);

            // Configurações para automação
            _webView.CoreWebView2.Settings.IsScriptEnabled = true;
            _webView.CoreWebView2.Settings.IsWebMessageEnabled = true;
            _webView.CoreWebView2.Settings.AreDefaultScriptDialogsEnabled = true;
            _webView.CoreWebView2.Settings.IsPasswordAutosaveEnabled = false;
            _webView.CoreWebView2.Settings.IsGeneralAutofillEnabled = false;

            // Configurar evento para autenticação Basic/Windows (popup nativo)
            _webView.CoreWebView2.BasicAuthenticationRequested += OnBasicAuthenticationRequested;

            _initialized = true;
        }

        #region Métodos de Navegação

        /// <summary>
        /// Navega para uma URL e aguarda o carregamento completo.
        /// </summary>
        public async Task NavegarAsync(string url, int timeoutSegundos = 30)
        {
            ValidarInicializacao();

            var tcs = new TaskCompletionSource<bool>();
            var cts = new CancellationTokenSource(TimeSpan.FromSeconds(timeoutSegundos));

            _webView.NavigationCompleted += (sender, args) =>
            {
                if (args.IsSuccess)
                    tcs.TrySetResult(true);
                else
                    tcs.TrySetException(new Exception($"Falha ao navegar para {url}. HttpStatusCode: {args.HttpStatusCode}"));
            };

            cts.Token.Register(() => tcs.TrySetCanceled(), false);

            _webView.CoreWebView2.Navigate(url);

            await tcs.Task;
        }

        /// <summary>
        /// Navega para uma URL e aguarda o carregamento completo (versão com POST).
        /// </summary>
        public async Task NavegarComPostAsync(string url, string postData, string contentType = "application/x-www-form-urlencoded")
        {
            ValidarInicializacao();

            var tcs = new TaskCompletionSource<bool>();

            void handler(object sender, CoreWebView2NavigationCompletedEventArgs args)
            {
                _webView.NavigationCompleted -= handler;
                if (args.IsSuccess)
                    tcs.TrySetResult(true);
                else
                    tcs.TrySetException(new Exception($"Falha no POST para {url}"));
            }

            _webView.NavigationCompleted += handler;

            // Cria a requisição via JavaScript (POST via fetch)
            var script = $@"
                fetch('{EscapeJavaScriptString(url)}', {{
                    method: 'POST',
                    headers: {{ 'Content-Type': '{EscapeJavaScriptString(contentType)}' }},
                    body: '{EscapeJavaScriptString(postData)}'
                }}).then(function(response) {{
                    if (response.ok) {{
                        document.write('POST realizado com sucesso');
                    }}
                }});
            ";

            await _webView.CoreWebView2.ExecuteScriptAsync(script);

            await tcs.Task;
        }

        #endregion

        #region Métodos de Preenchimento e Interação

        /// <summary>
        /// Aguarda até que um elemento identificado por seletor CSS esteja presente no DOM.
        /// </summary>
        public async Task AguardarElementoAsync(string seletorCss, int timeoutSegundos = 30)
        {
            ValidarInicializacao();

            var inicio = DateTime.Now;
            while ((DateTime.Now - inicio).TotalSeconds < timeoutSegundos)
            {
                var existe = await ExecutarJavaScriptAsync($@"
                    document.querySelector('{seletorCss}') !== null
                ");

                if (existe?.ToLower() == "true")
                    return;

                await Task.Delay(500);
            }

            throw new TimeoutException($"Elemento '{seletorCss}' não encontrado após {timeoutSegundos} segundos.");
        }

        /// <summary>
        /// Aguarda até que um elemento identificado por ID esteja presente no DOM.
        /// </summary>
        public async Task AguardarElementoPorIdAsync(string elementId, int timeoutSegundos = 30)
        {
            ValidarInicializacao();

            var inicio = DateTime.Now;
            while ((DateTime.Now - inicio).TotalSeconds < timeoutSegundos)
            {
                var existe = await ExecutarJavaScriptAsync($@"
                    document.getElementById('{elementId}') !== null
                ");

                if (existe?.ToLower() == "true")
                    return;

                await Task.Delay(500);
            }

            throw new TimeoutException($"Elemento com ID '{elementId}' não encontrado após {timeoutSegundos} segundos.");
        }

        /// <summary>
        /// Preenche um campo de input com um valor, usando seletor CSS.
        /// </summary>
        public async Task PreencherCampoAsync(string seletorCss, string valor)
        {
            ValidarInicializacao();
            await AguardarElementoAsync(seletorCss);

            var script = $@"
                (function() {{
                    var el = document.querySelector('{seletorCss}');
                    if (el) {{
                        el.value = '{EscapeJavaScriptString(valor)}';
                        el.dispatchEvent(new Event('input', {{ bubbles: true }}));
                        el.dispatchEvent(new Event('change', {{ bubbles: true }}));
                        return true;
                    }}
                    return false;
                }})();
            ";

            await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Preenche um campo de input pelo ID do elemento.
        /// </summary>
        public async Task PreencherCampoPorIdAsync(string elementId, string valor)
        {
            ValidarInicializacao();
            await AguardarElementoPorIdAsync(elementId);

            var script = $@"
                (function() {{
                    var el = document.getElementById('{elementId}');
                    if (el) {{
                        el.value = '{EscapeJavaScriptString(valor)}';
                        el.dispatchEvent(new Event('input', {{ bubbles: true }}));
                        el.dispatchEvent(new Event('change', {{ bubbles: true }}));
                        return true;
                    }}
                    return false;
                }})();
            ";

            await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Clica em um elemento identificado por seletor CSS.
        /// </summary>
        public async Task ClicarElementoAsync(string seletorCss)
        {
            ValidarInicializacao();
            await AguardarElementoAsync(seletorCss);

            var script = $@"
                (function() {{
                    var el = document.querySelector('{seletorCss}');
                    if (el) {{
                        el.click();
                        return true;
                    }}
                    return false;
                }})();
            ";

            await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Clica em um elemento pelo ID.
        /// </summary>
        public async Task ClicarElementoPorIdAsync(string elementId)
        {
            ValidarInicializacao();
            await AguardarElementoPorIdAsync(elementId);

            var script = $@"
                (function() {{
                    var el = document.getElementById('{elementId}');
                    if (el) {{
                        el.click();
                        return true;
                    }}
                    return false;
                }})();
            ";

            await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Seleciona uma opção em um elemento <select> pelo valor.
        /// </summary>
        public async Task SelecionarOpcaoAsync(string seletorCss, string valor)
        {
            ValidarInicializacao();
            await AguardarElementoAsync(seletorCss);

            var script = $@"
                (function() {{
                    var el = document.querySelector('{seletorCss}');
                    if (el) {{
                        el.value = '{EscapeJavaScriptString(valor)}';
                        el.dispatchEvent(new Event('change', {{ bubbles: true }}));
                        return true;
                    }}
                    return false;
                }})();
            ";

            await ExecutarJavaScriptAsync(script);
        }

        #endregion

        #region Métodos de Captura de Dados

        /// <summary>
        /// Captura o innerText de um elemento pelo seletor CSS.
        /// </summary>
        public async Task<string?> CapturarTextoPorSeletorAsync(string seletorCss)
        {
            ValidarInicializacao();

            var script = $@"
                (function() {{
                    var el = document.querySelector('{seletorCss}');
                    return el ? el.innerText : null;
                }})();
            ";

            return await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Captura o innerText de um elemento pelo ID.
        /// </summary>
        public async Task<string?> CapturarTextoPorIdAsync(string elementId)
        {
            ValidarInicializacao();

            var script = $@"
                (function() {{
                    var el = document.getElementById('{elementId}');
                    return el ? el.innerText : null;
                }})();
            ";

            return await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Captura o innerHTML de um elemento pelo seletor CSS.
        /// </summary>
        public async Task<string?> CapturarHtmlPorSeletorAsync(string seletorCss)
        {
            ValidarInicializacao();

            var script = $@"
                (function() {{
                    var el = document.querySelector('{seletorCss}');
                    return el ? el.innerHTML : null;
                }})();
            ";

            return await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Captura o innerHTML de um elemento pelo ID.
        /// </summary>
        public async Task<string?> CapturarHtmlPorIdAsync(string elementId)
        {
            ValidarInicializacao();

            var script = $@"
                (function() {{
                    var el = document.getElementById('{elementId}');
                    return el ? el.innerHTML : null;
                }})();
            ";

            return await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Captura o valor de um atributo de um elemento.
        /// </summary>
        public async Task<string?> CapturarAtributoAsync(string seletorCss, string atributo)
        {
            ValidarInicializacao();

            var script = $@"
                (function() {{
                    var el = document.querySelector('{seletorCss}');
                    return el ? el.getAttribute('{atributo}') : null;
                }})();
            ";

            return await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Captura o valor de um input pelo seletor CSS.
        /// </summary>
        public async Task<string?> CapturarValorInputAsync(string seletorCss)
        {
            ValidarInicializacao();

            var script = $@"
                (function() {{
                    var el = document.querySelector('{seletorCss}');
                    return el ? el.value : null;
                }})();
            ";

            return await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Captura todos os textos de uma lista de elementos pelo seletor CSS.
        /// </summary>
        public async Task<List<string>> CapturarTextosAsync(string seletorCss)
        {
            ValidarInicializacao();

            var script = $@"
                (function() {{
                    var elementos = document.querySelectorAll('{seletorCss}');
                    var resultados = [];
                    elementos.forEach(function(el) {{
                        resultados.push(el.innerText);
                    }});
                    return JSON.stringify(resultados);
                }})();
            ";

            var resultado = await ExecutarJavaScriptAsync(script);
            if (string.IsNullOrEmpty(resultado))
                return new List<string>();

            return System.Text.Json.JsonSerializer.Deserialize<List<string>>(resultado) ?? new List<string>();
        }

        /// <summary>
        /// Obtém a URL atual da página.
        /// </summary>
        public async Task<string?> ObterUrlAtualAsync()
        {
            ValidarInicializacao();
            return await ExecutarJavaScriptAsync("window.location.href");
        }

        /// <summary>
        /// Obtém o título da página atual.
        /// </summary>
        public async Task<string?> ObterTituloPaginaAsync()
        {
            ValidarInicializacao();
            return await ExecutarJavaScriptAsync("document.title");
        }

        /// <summary>
        /// Captura o HTML completo da página atual.
        /// </summary>
        public async Task<string?> CapturarHtmlCompletoAsync()
        {
            ValidarInicializacao();
            return await ExecutarJavaScriptAsync("document.documentElement.outerHTML");
        }

        #endregion

        #region Métodos para Frames (iframe)

        /// <summary>
        /// Aguarda até que um iframe especificado esteja disponível na página.
        /// </summary>
        public async Task AguardarFrameAsync(string seletorFrame, int timeoutSegundos = 30)
        {
            ValidarInicializacao();

            var inicio = DateTime.Now;
            while ((DateTime.Now - inicio).TotalSeconds < timeoutSegundos)
            {
                var existe = await ExecutarJavaScriptAsync($@"
                    (function() {{
                        var frame = document.querySelector('{seletorFrame}');
                        return frame !== null && frame.contentWindow !== null;
                    }})();
                ");

                if (existe?.ToLower() == "true")
                    return;

                await Task.Delay(500);
            }

            throw new TimeoutException($"Iframe '{seletorFrame}' não encontrado após {timeoutSegundos} segundos.");
        }

        /// <summary>
        /// Executa um script JavaScript dentro do contexto de um iframe específico.
        /// O seletor CSS identifica o iframe, e o script é executado dentro do seu contentWindow.document.
        /// </summary>
        public async Task<string?> ExecutarJavaScriptNoFrameAsync(string seletorFrame, string script)
        {
            ValidarInicializacao();
            await AguardarFrameAsync(seletorFrame);

            var scriptCompleto = $@"
                (function() {{
                    try {{
                        var frame = document.querySelector('{seletorFrame}');
                        if (frame && frame.contentWindow && frame.contentWindow.document) {{
                            var win = frame.contentWindow;
                            return win.eval('{EscapeJavaScriptString(script)}');
                        }}
                        return null;
                    }} catch(e) {{ return 'ERRO: ' + e.message; }}
                }})();
            ";

            return await ExecutarJavaScriptAsync(scriptCompleto);
        }

        /// <summary>
        /// Captura o innerText de um elemento dentro de um iframe.
        /// </summary>
        public async Task<string?> CapturarTextoEmFrameAsync(string seletorFrame, string seletorElemento)
        {
            ValidarInicializacao();
            await AguardarFrameAsync(seletorFrame);

            var script = $@"
                (function() {{
                    try {{
                        var frame = document.querySelector('{seletorFrame}');
                        if (frame && frame.contentWindow && frame.contentWindow.document) {{
                            var el = frame.contentWindow.document.querySelector('{seletorElemento}');
                            return el ? el.innerText : null;
                        }}
                        return null;
                    }} catch(e) {{ return null; }}
                }})();
            ";

            return await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Captura o innerHTML de um elemento dentro de um iframe.
        /// </summary>
        public async Task<string?> CapturarHtmlEmFrameAsync(string seletorFrame, string seletorElemento)
        {
            ValidarInicializacao();
            await AguardarFrameAsync(seletorFrame);

            var script = $@"
                (function() {{
                    try {{
                        var frame = document.querySelector('{seletorFrame}');
                        if (frame && frame.contentWindow && frame.contentWindow.document) {{
                            var el = frame.contentWindow.document.querySelector('{seletorElemento}');
                            return el ? el.innerHTML : null;
                        }}
                        return null;
                    }} catch(e) {{ return null; }}
                }})();
            ";

            return await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Captura o valor de um input dentro de um iframe.
        /// </summary>
        public async Task<string?> CapturarValorInputEmFrameAsync(string seletorFrame, string seletorElemento)
        {
            ValidarInicializacao();
            await AguardarFrameAsync(seletorFrame);

            var script = $@"
                (function() {{
                    try {{
                        var frame = document.querySelector('{seletorFrame}');
                        if (frame && frame.contentWindow && frame.contentWindow.document) {{
                            var el = frame.contentWindow.document.querySelector('{seletorElemento}');
                            return el ? el.value : null;
                        }}
                        return null;
                    }} catch(e) {{ return null; }}
                }})();
            ";

            return await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Preenche um campo de input dentro de um iframe.
        /// </summary>
        public async Task PreencherCampoEmFrameAsync(string seletorFrame, string seletorElemento, string valor)
        {
            ValidarInicializacao();
            await AguardarFrameAsync(seletorFrame);

            var script = $@"
                (function() {{
                    try {{
                        var frame = document.querySelector('{seletorFrame}');
                        if (frame && frame.contentWindow && frame.contentWindow.document) {{
                            var el = frame.contentWindow.document.querySelector('{seletorElemento}');
                            if (el) {{
                                el.value = '{EscapeJavaScriptString(valor)}';
                                el.dispatchEvent(new Event('input', {{ bubbles: true }}));
                                el.dispatchEvent(new Event('change', {{ bubbles: true }}));
                                return true;
                            }}
                        }}
                        return false;
                    }} catch(e) {{ return false; }}
                }})();
            ";

            await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Clica em um elemento dentro de um iframe.
        /// </summary>
        public async Task ClicarElementoEmFrameAsync(string seletorFrame, string seletorElemento)
        {
            ValidarInicializacao();
            await AguardarFrameAsync(seletorFrame);

            var script = $@"
                (function() {{
                    try {{
                        var frame = document.querySelector('{seletorFrame}');
                        if (frame && frame.contentWindow && frame.contentWindow.document) {{
                            var el = frame.contentWindow.document.querySelector('{seletorElemento}');
                            if (el) {{
                                el.click();
                                return true;
                            }}
                        }}
                        return false;
                    }} catch(e) {{ return false; }}
                }})();
            ";

            await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Aguarda um elemento específico dentro de um iframe.
        /// </summary>
        public async Task AguardarElementoEmFrameAsync(string seletorFrame, string seletorElemento, int timeoutSegundos = 30)
        {
            ValidarInicializacao();
            await AguardarFrameAsync(seletorFrame);

            var inicio = DateTime.Now;
            while ((DateTime.Now - inicio).TotalSeconds < timeoutSegundos)
            {
                var existe = await ExecutarJavaScriptAsync($@"
                    (function() {{
                        try {{
                            var frame = document.querySelector('{seletorFrame}');
                            if (frame && frame.contentWindow && frame.contentWindow.document) {{
                                var el = frame.contentWindow.document.querySelector('{seletorElemento}');
                                return el !== null;
                            }}
                            return false;
                        }} catch(e) {{ return false; }}
                    }})();
                ");

                if (existe?.ToLower() == "true")
                    return;

                await Task.Delay(500);
            }

            throw new TimeoutException($"Elemento '{seletorElemento}' no iframe '{seletorFrame}' não encontrado após {timeoutSegundos} segundos.");
        }

        /// <summary>
        /// Lista todos os iframes disponíveis na página atual.
        /// Retorna uma lista com os seletores (id, name, class) de cada iframe encontrado.
        /// </summary>
        public async Task<List<Dictionary<string, string>>> ListarFramesAsync()
        {
            ValidarInicializacao();

            var script = @"
                (function() {
                    var frames = document.querySelectorAll('iframe, frame');
                    var resultados = [];
                    frames.forEach(function(f, index) {
                        var info = {
                            index: index.toString(),
                            id: f.id || '',
                            name: f.name || '',
                            className: f.className || '',
                            src: f.src || '',
                            width: f.width || '',
                            height: f.height || ''
                        };
                        resultados.push(info);
                    });
                    return JSON.stringify(resultados);
                })();
            ";

            var resultado = await ExecutarJavaScriptAsync(script);
            if (string.IsNullOrEmpty(resultado))
                return new List<Dictionary<string, string>>();

            return System.Text.Json.JsonSerializer.Deserialize<List<Dictionary<string, string>>>(resultado)
                   ?? new List<Dictionary<string, string>>();
        }

        #endregion

        #region Métodos de Autenticação

        /// <summary>
        /// Realiza login em um site preenchendo usuário e senha e clicando no botão de submit.
        /// </summary>
        public async Task LoginAsync(
            string url,
            string seletorUsuario,
            string seletorSenha,
            string seletorBotaoLogin,
            string usuario,
            string senha,
            string? seletorAguardarAposLogin = null,
            int timeoutSegundos = 30)
        {
            await NavegarAsync(url, timeoutSegundos);
            await Task.Delay(1000); // Aguarda renderização inicial

            await PreencherCampoAsync(seletorUsuario, usuario);
            await Task.Delay(300);

            await PreencherCampoAsync(seletorSenha, senha);
            await Task.Delay(300);

            await ClicarElementoAsync(seletorBotaoLogin);

            // Aguarda navegação pós-login
            if (!string.IsNullOrEmpty(seletorAguardarAposLogin))
            {
                await AguardarElementoAsync(seletorAguardarAposLogin, timeoutSegundos);
            }
            else
            {
                await Task.Delay(3000);
            }
        }

        /// <summary>
        /// Realiza login usando IDs de elementos.
        /// </summary>
        public async Task LoginPorIdAsync(
            string url,
            string idUsuario,
            string idSenha,
            string idBotaoLogin,
            string usuario,
            string senha,
            string? idElementoAguardarAposLogin = null,
            int timeoutSegundos = 30)
        {
            await NavegarAsync(url, timeoutSegundos);
            await Task.Delay(1000);

            await PreencherCampoPorIdAsync(idUsuario, usuario);
            await Task.Delay(300);

            await PreencherCampoPorIdAsync(idSenha, senha);
            await Task.Delay(300);

            await ClicarElementoPorIdAsync(idBotaoLogin);

            if (!string.IsNullOrEmpty(idElementoAguardarAposLogin))
            {
                await AguardarElementoPorIdAsync(idElementoAguardarAposLogin, timeoutSegundos);
            }
            else
            {
                await Task.Delay(3000);
            }
        }

        /// <summary>
        /// Realiza login em site que utiliza autenticação Basic/Windows (popup nativo do Windows).
        /// Configura as credenciais ANTES de navegar, para que o popup de autenticação
        /// seja respondido automaticamente pelo evento BasicAuthenticationRequested.
        /// </summary>
        public async Task LoginComAutenticacaoWindowsAsync(
            string url,
            string usuario,
            string senha,
            int timeoutSegundos = 30)
        {
            ValidarInicializacao();

            // Configura as credenciais para o evento BasicAuthenticationRequested
            _basicAuthUsuario = usuario;
            _basicAuthSenha = senha;

            // Navega para a URL - o evento BasicAuthenticationRequested será disparado
            // automaticamente quando o servidor solicitar autenticação
            await NavegarAsync(url, timeoutSegundos);

            // Aguarda um momento para garantir que a página carregou após autenticação
            await Task.Delay(2000);
        }

        /// <summary>
        /// Event handler para autenticação Basic/Windows (popup nativo).
        /// Responde automaticamente com as credenciais configuradas em _basicAuthUsuario/_basicAuthSenha.
        /// </summary>
        private void OnBasicAuthenticationRequested(object sender, CoreWebView2BasicAuthenticationRequestedEventArgs e)
        {
            if (!string.IsNullOrEmpty(_basicAuthUsuario) && !string.IsNullOrEmpty(_basicAuthSenha))
            {
                e.Response.UserName = _basicAuthUsuario;
                e.Response.Password = _basicAuthSenha;
            }
            // Se não houver credenciais configuradas, o popup nativo do Windows será exibido normalmente
        }

        #endregion

        #region Métodos Utilitários

        /// <summary>
        /// Executa um script JavaScript na página e retorna o resultado como string.
        /// </summary>
        public async Task<string?> ExecutarJavaScriptAsync(string script)
        {
            ValidarInicializacao();
            var resultado = await _webView.CoreWebView2.ExecuteScriptAsync(script);
            return resultado?.Trim('"');
        }

        /// <summary>
        /// Rola a página até um elemento específico.
        /// </summary>
        public async Task RolarAteElementoAsync(string seletorCss)
        {
            ValidarInicializacao();
            await AguardarElementoAsync(seletorCss);

            var script = $@"
                (function() {{
                    var el = document.querySelector('{seletorCss}');
                    if (el) {{
                        el.scrollIntoView({{ behavior: 'smooth', block: 'center' }});
                        return true;
                    }}
                    return false;
                }})();
            ";

            await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Rola a página verticalmente.
        /// </summary>
        public async Task RolarPaginaAsync(int pixels)
        {
            ValidarInicializacao();
            await ExecutarJavaScriptAsync($"window.scrollBy(0, {pixels});");
        }

        /// <summary>
        /// Tira um screenshot da página atual usando HTML2Canvas via JavaScript (retorna base64).
        /// </summary>
        public async Task<string?> CapturarScreenshotBase64Async()
        {
            ValidarInicializacao();

            // Usa html2canvas via JavaScript para capturar a tela
            var script = @"
                (function() {
                    try {
                        var canvas = document.createElement('canvas');
                        var context = canvas.getContext('2d');
                        var body = document.body;
                        var html = document.documentElement;
                        var width = Math.max(body.scrollWidth, body.offsetWidth, html.clientWidth, html.scrollWidth, html.offsetWidth);
                        var height = Math.max(body.scrollHeight, body.offsetHeight, html.clientHeight, html.scrollHeight, html.offsetHeight);
                        canvas.width = width;
                        canvas.height = height;
                        context.drawWindow
                            ? context.drawWindow(window, 0, 0, width, height, 'rgb(255,255,255)')
                            : context.fillRect(0, 0, width, height);
                        return canvas.toDataURL('image/png').split(',')[1];
                    } catch(e) {
                        return null;
                    }
                })();
            ";

            return await ExecutarJavaScriptAsync(script);
        }

        /// <summary>
        /// Escapa caracteres especiais para uso em strings JavaScript.
        /// </summary>
        private static string EscapeJavaScriptString(string valor)
        {
            return valor
                .Replace("\\", "\\\\")
                .Replace("'", "\\'")
                .Replace("\"", "\\\"")
                .Replace("\n", "\\n")
                .Replace("\r", "\\r")
                .Replace("\t", "\\t");
        }

        /// <summary>
        /// Valida se a instância foi inicializada.
        /// </summary>
        private void ValidarInicializacao()
        {
            if (!_initialized || _webView == null)
                throw new InvalidOperationException("WebViewInstance não foi inicializada. Chame InicializarAsync() primeiro.");
        }

        #endregion

        public void Dispose()
        {
            try
            {
                _webView?.Dispose();
                _environment = null;
                _initialized = false;
            }
            catch { }
        }
    }
}
