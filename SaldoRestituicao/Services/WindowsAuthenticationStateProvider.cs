using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Claims;
using System.Security.Principal;
using System.Text;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Components.Authorization;

namespace Restituicao.Services
{
    public class WindowsAuthenticationStateProvider : AuthenticationStateProvider
    {
        private readonly IClaimsTransformation _claimsTransformation;
        public WindowsAuthenticationStateProvider(IClaimsTransformation claimsTransformation)
        {
            _claimsTransformation = claimsTransformation;
        }
        public override async Task<AuthenticationState> GetAuthenticationStateAsync()
        {
            // 1 Captura a identidade do WIndows
            WindowsIdentity identity = WindowsIdentity.GetCurrent();

            if(identity == null || !identity.IsAuthenticated)
            {
                // se nao autenticado (retorna usuario nao autenticado
                var anonymous = new ClaimsIdentity();
                return new AuthenticationState(new ClaimsPrincipal(new ClaimsIdentity()));                
            }

            //2 cria uma nova ClaimsIdentity a partir da identidate do WIndows
            var claimsIdentity = new ClaimsIdentity(identity.Claims, "Windows", ClaimTypes.Name, ClaimTypes.Role);

            //3 cria o ClaimPrincipal com a base na nova identity 
            var claimsPrincipal = new ClaimsPrincipal(claimsIdentity);

            //4 cria o AutnthicationStete
            var transformedPrincipal = await _claimsTransformation.TransformAsync(claimsPrincipal);

            // Nota : o AdClainsTransformter ira processar este ClaimPrincipal em seguinda
            // injetando a Reola(ADmin/usuario Nromal) a partir do Ef Core 

            return new AuthenticationState(transformedPrincipal);
        }

        public void NotifyAuthenticationStateChanged()
        {
            NotifyAuthenticationStateChanged(GetAuthenticationStateAsync());
        }
    }
}
