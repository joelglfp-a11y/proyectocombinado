using System.Configuration;
using System.Data;
using System.Net.Http;
using System.Windows;

namespace ProyectoWPF
{
    /// <summary>
    /// Interaction logic for App.xaml
    /// </summary>
    public partial class App : Application
    {
        public static readonly HttpClient Http = new HttpClient
        {
            BaseAddress = new Uri("http://localhost:8080/")
        };
    }

}
