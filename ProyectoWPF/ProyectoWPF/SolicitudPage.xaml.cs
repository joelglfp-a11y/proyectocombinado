using System;
using System.Collections.Generic;
using System.Globalization;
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
    /// Lógica de interacción para SolicitudPage.xaml
    /// </summary>
    public partial class SolicitudPage : Page
    {
        private int diasMinimos = 3;
        private bool permitirSolicitud = false;

        public SolicitudPage()
        {
            InitializeComponent();
        }

        private void ButtonBack_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new InicioPage());
        }

        private void dia_cambiado(object sender, SelectionChangedEventArgs e)
        {
            if (calendario.SelectedDate.HasValue)
            {
                DateTime seleccionada = calendario.SelectedDate.Value;
                DateTime fechaMinima = DateTime.Today.AddDays(diasMinimos);

                if (seleccionada < fechaMinima)
                {
                    lblAdvertenciaDia.Content = "Dia no válido!";
                    permitirSolicitud=false;
                    btnSolicitarDia.IsEnabled = false;
                } else
                {
                    lblAdvertenciaDia.Content = "";
                    permitirSolicitud = true;
                    btnSolicitarDia.IsEnabled = true;
                }

                txtboxDia.Text = seleccionada.ToString("dd/MM/yyyy");
            }
        }

        private void btnSolicitarDia_Click(object sender, RoutedEventArgs e)
        {
            //Mandar solicitud
            if(permitirSolicitud)
            {
                DateTime diaSolicitud = calendario.SelectedDate.Value;
                String infoAdicional = txtboxInfo.Text;
                MessageBox.Show("Solicitud enviada.");
            }
        }
    }
}
