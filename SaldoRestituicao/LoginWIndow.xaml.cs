using System;
using System.Collections.Generic;
using System.DirectoryServices.AccountManagement;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;
using DocumentFormat.OpenXml.Office2016.Drawing.ChartDrawing;
using Restituicao.Services;
using Restituicao.Util;

namespace Restituicao
{
    /// <summary>
    /// Lógica interna para LoginWIndow.xaml
    /// </summary>
    public partial class LoginWIndow : Window
    {
        private readonly UserService _userService;
        public LoginWIndow(UserService userService)
        {
            InitializeComponent();
            txtLogin.Text = Environment.UserName;
            _userService = userService;
        }

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                using (PrincipalContext pc = new PrincipalContext(ContextType.Domain, "CORP"))
                {
                    var ret = pc.ValidateCredentials(txtLogin.Text, txtSenha.Password);

                    if (ret)
                    {
                        if (_userService.Usuario == null)
                            _userService.Usuario = new Model.UsuarioModel();

                        _userService.Usuario.Login = txtLogin.Text;
                        _userService.Usuario.Senha = txtSenha.Password;

                        DialogResult = true;                        
                    }
                    else
                    {
                        MessageBox.Show("Usuário ou senha inválida");
                    }
                }
            }
            catch (Exception)
            {
                MessageBox.Show("Usuário ou senha inválida");
            }
        }

        private void btnCancelar_Click(object sender, RoutedEventArgs e)
        {

            DialogResult = false;
            this.Close();
        }
    }
}
