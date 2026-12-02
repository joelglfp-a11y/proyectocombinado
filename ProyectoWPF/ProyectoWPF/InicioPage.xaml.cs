using ProyectoWPF.Services;
using System;
using System.Collections.Generic;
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
    /// <summary>
    /// Lógica de interacción para InicioPage.xaml
    /// </summary>
    public partial class InicioPage : Page
    {
        public InicioPage()
        {
            InitializeComponent();

            var profesor = ApiService.ProfesorActual;

            if (profesor != null)
            {
                lblSesion.Content = "Bienvenido " + profesor.Nombre + " " + profesor.Apellidos;
            }
            else
            {
                lblSesion.Content = "Sesión no iniciada";
            }
        }

        private void btnPedirDia_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new BloqueoPage());
        }

        private void btnVerSolicitudes_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new HistorialPage());
        }

        private void btnDiasDisponibles_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new DiasDisponiblesPage());
        }

        private void btnSalir_Click(object sender, RoutedEventArgs e)
        {
            Application.Current.Shutdown();
        }

        private void btnCerrarSesion_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new LoginPage());
        }
    }
}
