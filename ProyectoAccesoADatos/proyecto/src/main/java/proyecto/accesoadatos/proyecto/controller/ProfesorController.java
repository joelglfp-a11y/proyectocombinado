package proyecto.accesoadatos.proyecto.controller;

import proyecto.accesoadatos.proyecto.domain.Profesor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.Optional;
import java.util.Set;

import static org.ietf.jgss.GSSException.UNAUTHORIZED;
import static proyecto.accesoadatos.proyecto.controller.Response.NOT_FOUND;

@RestController
public class ProfesorController {

    @Autowired
    private proyecto.accesoadatos.proyecto.service.ProfesorService profesorService;

    @GetMapping("/profesores") //Muestra todos los profesores
    public ResponseEntity<Set<Profesor>> getProfesores() {
        Set<Profesor> profesores = profesorService.findAll();
        return new ResponseEntity<>(profesores, HttpStatus.OK);
    }

    @GetMapping("/profesores/{usuario}") //Busca por usuario
    public ResponseEntity<Set<Profesor>> getProfesor(@PathVariable("usuario") String usuario) {
        Set<Profesor> profesores = profesorService.buscarPorUsuario(usuario);
        if (profesores.isEmpty())
            throw new proyecto.accesoadatos.proyecto.exception.ProfesorNotFoundException(usuario);

        return new ResponseEntity<>(profesores, HttpStatus.OK);
    }

    //profesoresbynombre?nombre=Hola
    @GetMapping("/profesoresbynombre") //Busca por nombre
    public ResponseEntity<Set<Profesor>> getProfesorByNombre(@RequestParam("nombre") String nombre) {
        Set<Profesor> profesores = profesorService.buscarPorNombre(nombre);
        return new ResponseEntity<>(profesores, HttpStatus.OK);
    }

    //profesoresbyapellidos?apellidos=Adios
    @GetMapping("/profesoresbyapellidos") //Busca por apellidos
    public ResponseEntity<Set<Profesor>> getProfesorByApellidos(@RequestParam("apellidos") String apellidos) {
        Set<Profesor> profesores = profesorService.buscarPorApellidos(apellidos);
        return new ResponseEntity<>(profesores, HttpStatus.OK);
    }

    //profesoresbynombreyapellidos?nombre=Hola&apellidos=Adios
    @GetMapping("/profesoresbynombreyapellidos") //Busca por nombre Y apellidos
    public ResponseEntity<Set<Profesor>> getProfesorByNombreYApellidos(
            @RequestParam("nombre") String nombre,
            @RequestParam("apellidos") String apellidos) {
        Set<Profesor> profesores = profesorService.buscarPorNombreYApellidos(nombre, apellidos);
        return new ResponseEntity<>(profesores, HttpStatus.OK);
    }

    //profesoresbynombreoapellidos?nombre=Hola&apellidos=Adios
    @GetMapping("/profesoresbynombreoapellidos") //Busca por nombre O apellidos
    public ResponseEntity<Set<Profesor>> getProfesorByNombreOApellidos(
            @RequestParam("nombre") String nombre,
            @RequestParam("apellidos") String apellidos) {
        Set<Profesor> profesores = profesorService.buscarPorNombreOApellidos(nombre, apellidos);
        return new ResponseEntity<>(profesores, HttpStatus.OK);
    }

    @PostMapping("/profesores") //Añade un profesor
    public ResponseEntity<Profesor> addProfesor(@RequestBody Profesor profesor) {
        Profesor addedProfesor = profesorService.addProfesor(profesor);
        return new ResponseEntity<>(addedProfesor, HttpStatus.OK);
    }

    @Autowired
    private proyecto.accesoadatos.proyecto.security.JwtUtil jwtUtil;

    @PostMapping("/profesoreslogin")
    public ResponseEntity<?> login(@RequestBody Map<String, String> datos) {
        return profesorService.login(datos.get("usuario"), datos.get("contrasenya"))
                .<ResponseEntity<?>>map(p -> new ResponseEntity<>(
                        Map.of("token", jwtUtil.generarToken(p), "profesor", p),
                        HttpStatus.OK))
                .orElseGet(() -> new ResponseEntity<>(
                        Response.errorResonse(UNAUTHORIZED, "Credenciales incorrectas"),
                        HttpStatus.UNAUTHORIZED));
    }

    @PostMapping("/profesoresloginadmin") // Login solo para administradores
    public ResponseEntity<?> loginAdmin(@RequestBody Map<String, String> datos) {
        Optional<Profesor> profesor = profesorService.login(datos.get("usuario"), datos.get("contrasenya"));

        // Usuario o contraseña incorrectos -> 401
        if (profesor.isEmpty()) {
            return new ResponseEntity<>(
                    Response.errorResonse(UNAUTHORIZED, "Credenciales incorrectas"),
                    HttpStatus.UNAUTHORIZED);
        }

        // Credenciales correctas pero no es administrador -> 403
        if (!profesor.get().isAdministrador()) {
            return new ResponseEntity<>(
                    Map.of("error", "El usuario no tiene permisos de administrador"),
                    HttpStatus.FORBIDDEN);
        }

        return new ResponseEntity<>(
                Map.of("token", jwtUtil.generarToken(profesor.get()), "profesor", profesor.get()),
                HttpStatus.OK);
    }

    @PutMapping("/profesores/{id}") //Modifica un profesor
    public ResponseEntity<Profesor> modifyProfesor(@PathVariable long id, @RequestBody Profesor newProfesor) {
        Profesor profesor = profesorService.modifyProfesor(id, newProfesor);
        return new ResponseEntity<>(profesor, HttpStatus.OK);
    }

    @DeleteMapping("/profesores/{usuario}") //Borra un profesor por usuario
    public ResponseEntity<Response> deleteProfesor(@PathVariable("usuario") String usuario) {
        profesorService.deleteProfesor(usuario);
        return new ResponseEntity<>(Response.noErrorResponse(), HttpStatus.OK);
    }



    // Body: {"imagen": "<base64>", "tipo": "image/jpeg"}  ("tipo" es opcional, por defecto image/jpeg)
    @PutMapping("/profesores/{id}/foto") //Sube o reemplaza la foto de perfil
    public ResponseEntity<?> subirFoto(@PathVariable long id, @RequestBody Map<String, String> datos) {
        try {
            profesorService.guardarFoto(id, datos.get("imagen"), datos.get("tipo"));
            return new ResponseEntity<>(Response.noErrorResponse(), HttpStatus.OK);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    @GetMapping("/profesores/{id}/foto") //Devuelve la imagen ya decodificada (bytes)
    public ResponseEntity<byte[]> getFoto(@PathVariable long id) {
        Profesor profesor = profesorService.findById(id)
                .orElseThrow(() -> new proyecto.accesoadatos.proyecto.exception.ProfesorNotFoundException(id));
        if (profesor.getFotoPerfil() == null)
            throw new proyecto.accesoadatos.proyecto.exception.ProfesorNotFoundException(id);
        return ResponseEntity.ok()
                .contentType(MediaType.parseMediaType(profesor.getFotoContentType()))
                .body(profesor.getFotoPerfil());
    }

    @DeleteMapping("/profesores/{id}/foto") //Elimina la foto de perfil
    public ResponseEntity<Response> deleteFoto(@PathVariable long id) {
        profesorService.eliminarFoto(id);
        return new ResponseEntity<>(Response.noErrorResponse(), HttpStatus.OK);
    }

    @ExceptionHandler(proyecto.accesoadatos.proyecto.exception.ProfesorNotFoundException.class)
    @ResponseBody
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public ResponseEntity<Response> handleException(proyecto.accesoadatos.proyecto.exception.ProfesorNotFoundException pnfe) {
        Response response = Response.errorResonse(NOT_FOUND, pnfe.getMessage());
        return new ResponseEntity<>(response, HttpStatus.NOT_FOUND);
    }
}