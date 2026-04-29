using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Restituicao.Services
{
    public class LayoutService
    {
        public static LayoutService Instance { get; }= new LayoutService();
        public event Action<bool>? OnToogleWebView;

        public void SetWebViewVisibility(bool show)
        {
            OnToogleWebView?.Invoke(show);
        }
    }
}
