using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Restituicao.Enum
{
    public class EnumsMultipag
    {
        public enum eTipoCampo
        {
            Literal = 1,
            Numerico = 2
        }



        public enum eAcrescentaZeroEsquerda
        {
            SIM = 1,
            NAO = 2
        }
        public enum eIgnoraRegistroZerado
        {
            SIM = 1,
            NAO = 2
        }

        public enum eTipoValor
        {
            NORMAL = 1,
            CPF = 2,
            CNPJ = 3
        }

        public enum eEtapaDetalheArquivoMultipag
        {
            ENVIADO = 1,
            RETORNO = 2
        }

        public enum eStatusDetalheArquivoMultipag
        {
            OK = 1,
            AguardandoRetorno = 2,
            ERRO = 3
        }


        public enum eEtapaArquivo
        {
            INCLUIDO = 1,
            ENVIADO = 2,
            RETORNO = 3
        }

        public enum eStatusArquivo
        {
            OK = 1,
            ERRO = 2
        }
    }
}
