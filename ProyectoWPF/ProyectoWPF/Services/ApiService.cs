using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Net.Http.Json;
using ProyectoWPF.Models;

namespace ProyectoWPF.Services
{
    public static class ApiService
    {
        public static readonly HttpClient Http = new HttpClient
        {
            BaseAddress = new Uri("http://localhost:8080/")
        };

        private static string? _usuario;
        private static string? _contrasenya;

        public static Profesor? ProfesorActual { get; private set; }

        public static async Task<bool> LoginAsync(string usuario, string contrasenya)
        {
            // Quitamos el token antiguo: un token caducado podría hacer fallar hasta el login
            Http.DefaultRequestHeaders.Authorization = null;

            var respuesta = await Http.PostAsJsonAsync("profesoreslogin",
                new LoginRequest { Usuario = usuario, Contrasenya = contrasenya });

            if (!respuesta.IsSuccessStatusCode)
                return false;

            var datos = await respuesta.Content.ReadFromJsonAsync<LoginResponse>();
            if (datos == null || string.IsNullOrEmpty(datos.Token))
                return false;

            Http.DefaultRequestHeaders.Authorization =
                new AuthenticationHeaderValue("Bearer", datos.Token);

            _usuario = usuario;
            _contrasenya = contrasenya;
            ProfesorActual = datos.Profesor;
            return true;
        }

        // GET que renueva el token solo si ha caducado
        public static async Task<T?> GetAsync<T>(string url)
        {
            var respuesta = await Http.GetAsync(url);

            if (respuesta.StatusCode == HttpStatusCode.Unauthorized && _usuario != null)
            {
                if (await LoginAsync(_usuario, _contrasenya!))
                    respuesta = await Http.GetAsync(url);
            }

            respuesta.EnsureSuccessStatusCode();
            return await respuesta.Content.ReadFromJsonAsync<T>();
        }
    }
}