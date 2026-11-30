using ProyectoWPF.Models;
using ProyectoWPF.Services;
using System;
using System.Collections.Generic;
using System.Net.Http;
using System.Net.Http.Json;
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



namespace ProyectoWPF
{
    public partial class LoginPage : Page
    {
        public LoginPage()
        {
            InitializeComponent();
        }

        

        private void TextBox_TextChanged(object sender, TextChangedEventArgs e)
        {

        }

        private void TextBox_TextChanged_1(object sender, TextChangedEventArgs e)
        {

        }

        private async void Button_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                var resultado = await ApiService.LoginAsync(
                    txtBoxUser.Text, pwBoxPassword.Password, soloAdmin: true);

                //MessageBox.Show($"Resultado: {resultado}");

                switch (resultado)
                {
                    case LoginResultado.Ok:
                        NavigationService.Navigate(new InicioPage());
                        break;
                    case LoginResultado.SinPermisos:
                        MessageBox.Show("Este usuario no tiene permisos de administrador");
                        break;
                    default:
                        MessageBox.Show("Usuario o contraseña incorrectos");
                        break;
                }
            }
            catch (HttpRequestException)
            {
                MessageBox.Show("No se pudo conectar con el servidor.");
            }
        }
    }
}
