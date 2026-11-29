package proyecto.accesoadatos.proyecto;

import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import proyecto.accesoadatos.proyecto.domain.Profesor;
import proyecto.accesoadatos.proyecto.repository.ProfesorRepository;
import proyecto.accesoadatos.proyecto.service.ProfesorService;
import proyecto.accesoadatos.proyecto.service.ProfesorServiceImpl;

@SpringBootApplication
public class ProyectoApplication {

	public static void main(String[] args) {
		SpringApplication.run(ProyectoApplication.class, args);
	}

    @Bean
    CommandLineRunner migrarContrasenyas(ProfesorServiceImpl servicio) {
        return args -> servicio.hashearContrasenyasAntiguas();
    }

    @Bean
    CommandLineRunner usuarioInicial(ProfesorService servicio, ProfesorRepository repo) {
        return args -> {
            if (repo.findByUsuario("admin").isEmpty()) {
                Profesor p = new Profesor("admin", "admin", "Admin", "Sistema",
                        "00000000A", "46001", "Valencia", "600000000",
                        "Calle Admin 1", "Secundaria", "Informática", "Informática");
                servicio.addProfesor(p);   // aquí se hashea con BCrypt
            }
        };
    }
}
