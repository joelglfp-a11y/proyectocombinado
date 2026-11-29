using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Controls.Primitives;
using System.Windows.Input;
using System.Windows.Media;
using ProyectoWPF.Models;
using ProyectoWPF.Services;

namespace ProyectoWPF
{
    /// <summary>
    /// Lógica de interacción para BloqueoPage.xaml
    /// </summary>
    public partial class BloqueoPage : Page
    {
        private static readonly Brush ColorBloqueado = new SolidColorBrush(Color.FromRgb(50, 50, 50));
        private static readonly Brush ColorSeleccionado = Brushes.LightCoral;

        // Días que ya están bloqueados en la API
        private readonly HashSet<DateOnly> bloqueados = new HashSet<DateOnly>();

        // Días seleccionados ahora mismo (siempre ordenados y seguidos)
        private readonly List<DateOnly> seleccion = new List<DateOnly>();

        public BloqueoPage()
        {
            InitializeComponent();

            // El calendario reutiliza sus botones al cambiar de mes,
            // así que repintamos cada vez que se redibuja
            calendario.LayoutUpdated += (s, e) => PintarDias(calendario);
        }

        private void ButtonBack_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new InicioPage());
        }

        // Al abrir la pantalla carga los días que ya están bloqueados
        private async void Page_Loaded(object sender, RoutedEventArgs e)
        {
            try
            {
                var lista = await ApiService.GetAsync<List<Calendario>>("calendario");
                if (lista != null)
                {
                    foreach (var bloqueo in lista)
                        bloqueados.Add(bloqueo.Fecha);
                }
                PintarDias(calendario);
            }
            catch (Exception ex)
            {
                MessageBox.Show("No se pudieron cargar los días bloqueados: " + ex.Message);
            }
        }

        // Clic en un día del calendario
        private async void Dia_Click(object sender, MouseButtonEventArgs e)
        {
            if (((FrameworkElement)sender).DataContext is not DateTime fecha)
                return;

            DateOnly dia = DateOnly.FromDateTime(fecha);
            lblAdvertencia.Content = "";

            // Los días bloqueados no se pueden seleccionar,
            // pero con doble clic se puede borrar su bloqueo
            if (bloqueados.Contains(dia))
            {
                if (e.ClickCount == 2)
                    await BorrarBloqueo(dia);
                return;
            }

            if (seleccion.Contains(dia))
            {
                // Solo se puede quitar un día de los extremos para no dejar huecos
                if (dia != seleccion.First() && dia != seleccion.Last())
                {
                    lblAdvertencia.Content = "Solo puedes quitar los días de los extremos.";
                    return;
                }
                seleccion.Remove(dia);
            }
            else if (seleccion.Count == 0
                     || dia == seleccion.First().AddDays(-1)
                     || dia == seleccion.Last().AddDays(1))
            {
                seleccion.Add(dia);
                seleccion.Sort();
            }
            else
            {
                lblAdvertencia.Content = "Solo se pueden seleccionar días adyacentes.";
                return;
            }

            ActualizarPantalla();
        }

        private async void btnConfirmar_Click(object sender, RoutedEventArgs e)
        {
            if (seleccion.Count == 0)
                return;

            string motivo = string.IsNullOrWhiteSpace(txtboxMotivo.Text) ? "Sin especificar" : txtboxMotivo.Text.Trim();
            DateOnly inicio = seleccion.First();
            DateOnly fin = seleccion.Last();

            btnConfirmar.IsEnabled = false;
            try
            {
                HttpResponseMessage respuesta;

                if (seleccion.Count == 1)
                {
                    // Bloqueo individual
                    respuesta = await ApiService.PostAsync("calendarios",
                        new Calendario { Fecha = inicio, Motivo = motivo });
                }
                else
                {
                    // Bloqueo por rango
                    string url = $"calendariorango?inicio={inicio:yyyy-MM-dd}&fin={fin:yyyy-MM-dd}&motivo={Uri.EscapeDataString(motivo)}";
                    respuesta = await ApiService.PostAsync<object?>(url, null);
                }

                if (!respuesta.IsSuccessStatusCode)
                {
                    MessageBox.Show("No se pudo bloquear (código " + (int)respuesta.StatusCode + ").");
                    return;
                }

                foreach (DateOnly dia in seleccion)
                    bloqueados.Add(dia);

                seleccion.Clear();
                txtboxMotivo.Text = "";
                ActualizarPantalla();
                MessageBox.Show("Días bloqueados.");
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error al conectar con la API: " + ex.Message);
            }
            finally
            {
                btnConfirmar.IsEnabled = seleccion.Count > 0;
            }
        }

        // Pregunta si se quiere borrar el bloqueo de un día y, si se confirma, lo borra en la API
        private async Task BorrarBloqueo(DateOnly dia)
        {
            var confirmacion = MessageBox.Show("¿Borrar bloqueo?", "Confirmar",
                MessageBoxButton.YesNo, MessageBoxImage.Question);

            if (confirmacion != MessageBoxResult.Yes)
                return;

            try
            {
                var respuesta = await ApiService.DeleteAsync($"calendarios/{dia:yyyy-MM-dd}");

                if (!respuesta.IsSuccessStatusCode)
                {
                    MessageBox.Show("No se pudo borrar el bloqueo (código " + (int)respuesta.StatusCode + ").");
                    return;
                }

                bloqueados.Remove(dia);
                PintarDias(calendario);
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error al conectar con la API: " + ex.Message);
            }
        }

        // Actualiza el texto de días seleccionados, el botón y los colores
        private void ActualizarPantalla()
        {
            if (seleccion.Count == 0)
                txtboxDias.Text = "";
            else if (seleccion.Count == 1)
                txtboxDias.Text = seleccion[0].ToString("dd/MM/yyyy");
            else
                txtboxDias.Text = seleccion.First().ToString("dd/MM/yyyy") + " - " + seleccion.Last().ToString("dd/MM/yyyy");

            btnConfirmar.IsEnabled = seleccion.Count > 0;
            PintarDias(calendario);
        }

        // Recorre los botones de día del calendario y les pone el color que toque
        private void PintarDias(DependencyObject padre)
        {
            int hijos = VisualTreeHelper.GetChildrenCount(padre);
            for (int i = 0; i < hijos; i++)
            {
                DependencyObject hijo = VisualTreeHelper.GetChild(padre, i);

                if (hijo is CalendarDayButton boton && boton.DataContext is DateTime fecha)
                {
                    DateOnly dia = DateOnly.FromDateTime(fecha);

                    if (bloqueados.Contains(dia))
                    {
                        boton.Background = ColorBloqueado;
                        boton.Foreground = Brushes.White;
                    }
                    else if (seleccion.Contains(dia))
                    {
                        boton.Background = ColorSeleccionado;
                        boton.ClearValue(Control.ForegroundProperty);
                    }
                    else
                    {
                        boton.Background = Brushes.Transparent;
                        boton.ClearValue(Control.ForegroundProperty);
                    }
                }
                else
                {
                    PintarDias(hijo);
                }
            }
        }
    }
}
