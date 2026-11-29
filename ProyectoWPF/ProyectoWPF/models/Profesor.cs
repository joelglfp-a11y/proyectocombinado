using System.Text.Json.Serialization;

namespace ProyectoWPF.Models
{
    public class Profesor
    {
        [JsonPropertyName("id_profesor")]
        public long IdProfesor { get; set; }

        [JsonPropertyName("usuario")]
        public string Usuario { get; set; } = "";

        [JsonPropertyName("contrasenya")]
        public string Contrasenya { get; set; } = "";

        [JsonPropertyName("nombre")]
        public string Nombre { get; set; } = "";

        [JsonPropertyName("apellidos")]
        public string Apellidos { get; set; } = "";

        [JsonPropertyName("dni")]
        public string Dni { get; set; } = "";

        [JsonPropertyName("cp")]
        public string Cp { get; set; } = "";

        [JsonPropertyName("localidad")]
        public string Localidad { get; set; } = "";

        [JsonPropertyName("telefono")]
        public string Telefono { get; set; } = "";

        [JsonPropertyName("direccion")]
        public string Direccion { get; set; } = "";

        [JsonPropertyName("cuerpo")]
        public string Cuerpo { get; set; } = "";

        [JsonPropertyName("especialidad")]
        public string Especialidad { get; set; } = "";

        [JsonPropertyName("departamento")]
        public string Departamento { get; set; } = "";

        [JsonPropertyName("administrador")]
        public bool Administrador { get; set; }

        public override string ToString()
        {
            return $"{Nombre} {Apellidos}";
        }
    }
}