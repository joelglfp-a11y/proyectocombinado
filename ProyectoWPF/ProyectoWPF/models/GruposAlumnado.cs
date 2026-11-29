using System.Text.Json.Serialization;

namespace ProyectoWPF.Models
{
    public class GruposAlumnado
    {
        [JsonPropertyName("id_gruposAlumnado")]
        public long IdGruposAlumnado { get; set; }

        [JsonPropertyName("id_profesor")]
        public long IdProfesor { get; set; }

        public override string ToString()
        {
            return $"GruposAlumnado{{id_gruposAlumnado={IdGruposAlumnado}, id_profesor={IdProfesor}}}";
        }
    }
}