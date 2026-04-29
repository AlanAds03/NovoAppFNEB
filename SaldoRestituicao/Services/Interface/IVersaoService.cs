using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Restituicao.Model;

namespace Restituicao.Services.Interface
{
    public interface IVersaoService
    {
        VersaoAppModel? ObterVersaoApp(string version);

    }
}