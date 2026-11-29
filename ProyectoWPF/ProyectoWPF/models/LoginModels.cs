using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace ProyectoWPF.Models
{
    public class LoginRequest
    {
        [JsonPropertyName("usuario")]
        public string Usuario { get; set; } = "";

        [JsonPropertyName("contrasenya")]
        public string Contrasenya { get; set; } = "";
    }

    public class LoginResponse
    {
        [JsonPropertyName("token")]
        public string Token { get; set; } = "";

        [JsonPropertyName("profesor")]
        public Profesor? Profesor { get; set; }
    }
}