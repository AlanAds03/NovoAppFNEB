using System;
using System.Collections.Generic;
using System.DirectoryServices.AccountManagement;
using System.Linq;
using System.Security.Claims;
using System.Security.Principal;
using System.Text;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Authentication;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Restituicao.Data;
using Restituicao.Model;
using System.Security.Claims;

namespace Restituicao.Services
{
    public class AdClaimsTransformer : IClaimsTransformation
    {
        private readonly IServiceScopeFactory _scopeFactory;
        private UserService _user;
        private readonly object _lock = new object();

        public AdClaimsTransformer(IServiceScopeFactory scopeFactory,
                                   UserService user)
        {
            _scopeFactory = scopeFactory;

            if (user.Usuario == null)
                user.Usuario = new UsuarioModel();
            _user = user;

        }
        public async Task<ClaimsPrincipal> TransformAsync(ClaimsPrincipal principal)
        {
            // O Active Directory já autenticou o usuário
            // o principal.Identity contem o nome de usuário ( Ex: DOMAINusuername
            string userName = "";
            if (principal.Identity is null || !principal.Identity.IsAuthenticated)
            {
                return principal;
            }

            // 1 Obter o nome de usuario completo do AD CRISTINA SODRE CHAVES

            if (_user.Usuario.Login == null)
            {
                userName = principal.Identity.Name;
            }
            else
            {
                userName = _user.Usuario.Login;
            }

#if DEBUG
            userName = "CORP\\F955223";
            //userName = "Supervisor";
            //userName = "Supervisor2";
            //userName = "Analista4";
            //userName = "Consulta";
            //userName = "CORP\\I312967"; jessica
            //userName = "CORP\\i375179"; eliis            
            //userName = "CORP\\F945066";
            //userName = "CORP\\I328685"; thays
            //userName = "CORP\\F875092";andriea
#endif
            //userName = "CORP\\F955223"; Ro
            //userName = "CORP\\I369142"; Karine
            //userName = "CORP\\i375179";
            // I328685 // thais
            //            userName = "CORP\\F945066" adriano;




            if (string.IsNullOrEmpty(userName))
            {
                return principal;
            }

            userName = userName.Replace("CORP\\", "");
            string nomeCompleto = "";
            string email = "";

            //buscar o nome completo e Email 

            try
            {
#if DEBUG

                _user.Usuario.Login = userName;
                _user.Usuario.NomeCompleto = nomeCompleto;
                _user.Usuario.Email = email;

#else

    
                using (var pc = new PrincipalContext(ContextType.Domain))
                {
                    using (var userPrincipal = UserPrincipal.FindByIdentity(pc, IdentityType.SamAccountName, userName))
                    {
                        if (userPrincipal != null)
                        {
                            nomeCompleto = userPrincipal.DisplayName;
                            email = userPrincipal.EmailAddress;

                            ((ClaimsIdentity)principal.Identity).AddClaim(new System.Security.Claims.Claim(ClaimTypes.Email, email));
                            ((ClaimsIdentity)principal.Identity).AddClaim(new System.Security.Claims.Claim("NomeCompleto", nomeCompleto));

                            _user.Usuario.Login = userName;
                            _user.Usuario.NomeCompleto = nomeCompleto;
                            _user.Usuario.Email = email;

                        }
                    }
                }
            
            
#endif
            }
            catch (Exception)
            {

                throw;
            }

            //if (_user.JaVerificado)
            //    return principal;

            lock (_lock)
            {


                //criar um novo escopo 
                using (var scope = _scopeFactory.CreateScope())
                {
                    var _context = scope.ServiceProvider.GetRequiredService<AppDbContext>();

                    //2 Buscar o usuario no banco de dados 
                    var usuarioDb = _context.Usuarios
                                            //.AsNoTracking() // nao precisa rastrearrsrsrs
                                            .FirstOrDefaultAsync(x => x.Login.ToUpper() == userName.ToUpper()).Result;


                    if (usuarioDb == null)
                    {
                        var novoUsuario = new UsuarioModel { NomeCompleto = nomeCompleto, Perfil = "Analista", Email = email, DataCadastro = DateTime.Now, UsuarioAtivo = true, Login = userName };

                        _context.Usuarios.Add(novoUsuario);
                        _context.SaveChanges();

                        _user.Usuario.UsuarioID = novoUsuario.UsuarioID;
                        _user.Usuario.Perfil = "Analista";
                        _user.Usuario.UsuarioAtivo = true;

                    }
                    else
                    {
                        //3 se o usuario for encontrato e tiver um perfil , injeta a Role Claim
                        if (usuarioDb != null && !string.IsNullOrEmpty(usuarioDb.Perfil))
                        {
                            //cria uma nova identitida com as claims exisntes
                            var identity = (ClaimsIdentity)principal.Identity;

                            //Adiciona a claim de pErfil(Role)baseado no valor do banco de dados
                            //ClaimType.Role é o tipo padrão que o atrigui [Authorize(ROles="..."espera
                            identity.AddClaim(new Claim(ClaimTypes.Role, usuarioDb.Perfil));

                            if (_user.Usuario.UsuarioID == 6)
                            {
                                if (!identity.Claims.Any(x => x.Type == ClaimTypes.Role && x.Value == "Admin"))
                                {
                                    identity.AddClaim(new Claim(ClaimTypes.Role, "Admin"));
                                }

                                if (!identity.Claims.Any(x => x.Type == ClaimTypes.Role && x.Value == "Supervisor"))
                                {
                                    identity.AddClaim(new Claim(ClaimTypes.Role, "Supervisor"));
                                }
                            }

                            // se precisar de mais informacoes
                            _user.Usuario.UsuarioID = usuarioDb.UsuarioID;
                            _user.Usuario.Perfil = usuarioDb.Perfil;
                            _user.Usuario.UsuarioAtivo = true;

                        }
                    }


                }
            }
            _user.JaVerificado = true;

            return principal;
        }
    }
}
