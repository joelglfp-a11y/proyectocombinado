using System.Text.Json.Serialization;

namespace ProyectoWPF.Models
{
    public class SesionHorario
    {
        [JsonPropertyName("id_sesionHorario")]
        public long IdSesionHorario { get; set; }

        [JsonPropertyName("id_grupo")]
        public long IdGrupo { get; set; }

        [JsonPropertyName("id_profesor")]
        public long IdProfesor { get; set; }

        [JsonPropertyName("hora_inicio")]
        public string HoraInicio { get; set; } = "";

        [JsonPropertyName("hora_fin")]
        public string HoraFin { get; set; } = "";

        [JsonPropertyName("dia_semana")]
        public string DiaSemana { get; set; } = "";

        // Relaciones (pueden llegar null; ver nota sobre LAZY)
        [JsonPropertyName("gruposAlumnado")]
        public GruposAlumnado? GruposAlumnado { get; set; }

        [JsonPropertyName("profesor")]
        public Profesor? Profesor { get; set; }

        public override string ToString()
        {
            return $"SesionHorario{{id={IdSesionHorario}, grupo={IdGrupo}, profesor={IdProfesor}, {DiaSemana} {HoraInicio}-{HoraFin}}}";
        }
    }
}