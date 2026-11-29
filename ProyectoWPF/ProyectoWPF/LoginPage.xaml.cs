using ProyectoWPF.Models;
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
                var calendarios = await App.Http.GetFromJsonAsync<List<Calendario>>("calendario");
                var profesores = await App.Http.GetFromJsonAsync<List<Profesor>>("profesores");
                //MessageBox.Show(calendarios[0].Fecha.ToString());
                //MessageBox.Show(profesores[0].ToString() + "");
                NavigationService.Navigate(new InicioPage());
            }
            catch (HttpRequestException)
            {
                MessageBox.Show("No se pudo conectar con el servidor.");
            }
        }
    }
}
