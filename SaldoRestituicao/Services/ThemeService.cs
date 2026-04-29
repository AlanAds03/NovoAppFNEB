using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.JSInterop;

namespace Restituicao.Services
{
    public class ThemeService
    {
        private readonly IJSRuntime _js;
        private string _currentTheme = "default";

        public event Action? OnThemeChanged;

        public string CurrentTheme => _currentTheme;

        public bool IsDaltonico => _currentTheme == "daltonico";

        public ThemeService(IJSRuntime js)
        {
            _js = js;
        }

        public async Task Inicializar()
        {
            try
            {
                var temaSalvo = await _js.InvokeAsync<string>("localStorage.getItem", "theme");
                if (!string.IsNullOrEmpty(temaSalvo) && (temaSalvo == "default" || temaSalvo == "daltonico"))
                {
                    _currentTheme = temaSalvo;
                }
            }
            catch
            {
                _currentTheme = "default";
            }

            AplicarTema();
        }

        public async Task AlternarTema()
        {
            _currentTheme = _currentTheme == "default" ? "daltonico" : "default";
            await _js.InvokeVoidAsync("localStorage.setItem", "theme", _currentTheme);
            AplicarTema();
        }

        public async Task DefinirTema(string tema)
        {
            if (tema != "default" && tema != "daltonico")
                return;

            _currentTheme = tema;
            await _js.InvokeVoidAsync("localStorage.setItem", "theme", _currentTheme);
            AplicarTema();
        }

        private void AplicarTema()
        {
            OnThemeChanged?.Invoke();
        }
    }
}
