using ProyectoWPF.Models;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Net.Http.Json;
using System.Windows;

namespace ProyectoWPF.Services
{
    public enum LoginResultado
    {
        Ok,
        CredencialesIncorrectas,
        SinPermisos
    }

    public static class ApiService
    {
        public static readonly HttpClient Http = new HttpClient
        {
            BaseAddress = new Uri("http://localhost:8080/")
        };

        // Credenciales en memoria para renovar el token cuando caduca
        private static string? _usuario;
        private static string? _contrasenya;
        private static bool _soloAdmin;

        public static Profesor? ProfesorActual { get; private set; }

        public static async Task<LoginResultado> LoginAsync(
            string usuario, string contrasenya, bool soloAdmin = false)
        {
            // Quitamos el token antiguo: uno caducado podría hacer fallar hasta el login
            Http.DefaultRequestHeaders.Authorization = null;

            string ruta = soloAdmin ? "profesoresloginadmin" : "profesoreslogin";
            //MessageBox.Show($"Llamando a: {ruta}");

            var respuesta = await Http.PostAsJsonAsync(ruta,
                new LoginRequest { Usuario = usuario, Contrasenya = contrasenya });

            var cuerpo = await respuesta.Content.ReadAsStringAsync();
            //MessageBox.Show($"Código: {(int)respuesta.StatusCode}\nUsuario enviado: {usuario}\nRespuesta: {cuerpo}");

            if (respuesta.StatusCode == HttpStatusCode.Forbidden)
                return LoginResultado.SinPermisos;

            if (!respuesta.IsSuccessStatusCode)
                return LoginResultado.CredencialesIncorrectas;

            var datos = await respuesta.Content.ReadFromJsonAsync<LoginResponse>();
            if (datos == null || string.IsNullOrEmpty(datos.Token))
                return LoginResultado.CredencialesIncorrectas;

            Http.DefaultRequestHeaders.Authorization =
                new AuthenticationHeaderValue("Bearer", datos.Token);

            _usuario = usuario;
            _contrasenya = contrasenya;
            _soloAdmin = soloAdmin;
            ProfesorActual = datos.Profesor;
            return LoginResultado.Ok;
        }

        // Si el servidor responde 401 (token caducado), renueva el token y repite la petición
        private static async Task<HttpResponseMessage> EnviarAsync(Func<Task<HttpResponseMessage>> peticion)
        {
            var respuesta = await peticion();

            if (respuesta.StatusCode == HttpStatusCode.Unauthorized && _usuario != null)
            {
                if (await LoginAsync(_usuario, _contrasenya!, _soloAdmin) == LoginResultado.Ok)
                    respuesta = await peticion();
            }

            return respuesta;
        }

        public static async Task<T?> GetAsync<T>(string url)
        {
            var respuesta = await EnviarAsync(() => Http.GetAsync(url));
            respuesta.EnsureSuccessStatusCode();
            return await respuesta.Content.ReadFromJsonAsync<T>();
        }

        public static async Task<HttpResponseMessage> PostAsync<T>(string url, T datos)
        {
            return await EnviarAsync(() => Http.PostAsJsonAsync(url, datos));
        }

        public static async Task<HttpResponseMessage> PutAsync<T>(string url, T datos)
        {
            return await EnviarAsync(() => Http.PutAsJsonAsync(url, datos));
        }

        public static async Task<HttpResponseMessage> DeleteAsync(string url)
        {
            return await EnviarAsync(() => Http.DeleteAsync(url));
        }
    }
}