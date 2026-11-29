using System.Text.Json.Serialization;

namespace ProyectoWPF.Models
{
    public class Calendario
    {
        [JsonPropertyName("id_calendario")]
        public long IdCalendario { get; set; }

        [JsonPropertyName("fecha")]
        public DateOnly Fecha { get; set; }

        [JsonPropertyName("motivo")]
        public string? Motivo { get; set; }
    }
}