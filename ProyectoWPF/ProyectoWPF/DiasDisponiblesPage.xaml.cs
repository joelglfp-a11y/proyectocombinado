using ProyectoWPF.Models;
using ProyectoWPF.Services;
using System;
using System.Collections.Generic;
using System.Globalization;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Controls.Primitives;
using System.Windows.Input;
using System.Windows.Media;

namespace ProyectoWPF
{
    public partial class DiasDisponiblesPage : Page
    {
        private static readonly Brush ColorDisponible = new SolidColorBrush(Color.FromRgb(198, 239, 206));
        private static readonly Brush ColorBloqueado = new SolidColorBrush(Color.FromRgb(255, 199, 206));

        // Dias bloqueados de la api
        private readonly Dictionary<DateOnly, string> bloqueados = new Dictionary<DateOnly, string>();

        public DiasDisponiblesPage()
        {
            InitializeComponent();

            // cuando se actualiza pinta otra vez
            calendario.LayoutUpdated += (s, e) => PintarDias(calendario);
        }

        private void ButtonBack_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new InicioPage());
        }

        // cargar bloqueos
        private async void Page_Loaded(object sender, RoutedEventArgs e)
        {
            try
            {
                var lista = await ApiService.GetAsync<List<Calendario>>("calendario");
                if (lista != null)
                {
                    foreach (var bloqueo in lista)
                    {
                        string motivo = string.IsNullOrWhiteSpace(bloqueo.Motivo) ? "Sin especificar" : bloqueo.Motivo;
                        bloqueados[bloqueo.Fecha] = motivo;
                    }
                }
                PintarDias(calendario);
            }
            catch (Exception ex)
            {
                MessageBox.Show("No se pudieron cargar los días: " + ex.Message);
            }
        }

        // mostrar al hacer click
        private void Dia_Click(object sender, MouseButtonEventArgs e)
        {
            if (((FrameworkElement)sender).DataContext is not DateTime fecha)
                return;

            DateOnly dia = DateOnly.FromDateTime(fecha);
            string texto = dia.ToString("dd/MM/yyyy") + "\n";

            if (bloqueados.ContainsKey(dia))
            {
                texto += "Estado: Bloqueado\n";
                texto += "Motivo: " + bloqueados[dia];
            }
            else
            {
                texto += "Estado: Disponible";
            }

            txtEstado.Text = texto;
        }

        private void PintarDias(DependencyObject padre)
        {
            int hijos = VisualTreeHelper.GetChildrenCount(padre);
            for (int i = 0; i < hijos; i++)
            {
                DependencyObject hijo = VisualTreeHelper.GetChild(padre, i);

                if (hijo is CalendarDayButton boton && boton.DataContext is DateTime fecha)
                {
                    DateOnly dia = DateOnly.FromDateTime(fecha);

                    if (bloqueados.ContainsKey(dia))
                        boton.Background = ColorBloqueado;
                    else
                        boton.Background = ColorDisponible;
                }
                else
                {
                    PintarDias(hijo);
                }
            }
        }
    }
}