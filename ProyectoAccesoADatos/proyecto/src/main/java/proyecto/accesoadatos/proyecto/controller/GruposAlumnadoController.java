package proyecto.accesoadatos.proyecto.controller;

import proyecto.accesoadatos.proyecto.domain.GruposAlumnado;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Set;

import static proyecto.accesoadatos.proyecto.controller.Response.NOT_FOUND;

@RestController
public class GruposAlumnadoController {

    @Autowired
    private proyecto.accesoadatos.proyecto.service.GruposAlumnadoService gruposAlumnadoService;

    @GetMapping("/gruposalumnado") //Muestra todos los grupos
    public ResponseEntity<Set<GruposAlumnado>> getGruposAlumnado() {
        Set<GruposAlumnado> grupos = gruposAlumnadoService.findAll();
        return new ResponseEntity<>(grupos, HttpStatus.OK);
    }

    @GetMapping("/gruposalumnado/{id}") //Busca por id
    public ResponseEntity<GruposAlumnado> getGrupoAlumnado(@PathVariable("id") long id) {
        GruposAlumnado grupo = gruposAlumnadoService.findById(id)
                .orElseThrow(() -> new proyecto.accesoadatos.proyecto.exception.GruposAlumnadoNotFoundException(id));
        return new ResponseEntity<>(grupo, HttpStatus.OK);
    }

    //gruposalumnadobyprofesor?idProfesor=1
    @GetMapping("/gruposalumnadobyprofesor") //Busca por id de profesor
    public ResponseEntity<Set<GruposAlumnado>> getGruposAlumnadoByProfesor(@RequestParam("idProfesor") long idProfesor) {
        Set<GruposAlumnado> grupos = gruposAlumnadoService.buscarPorProfesor(idProfesor);
        return new ResponseEntity<>(grupos, HttpStatus.OK);
    }

    // {"id_profesor": 1}
    @PostMapping("/gruposalumnado") //Añade un grupo
    public ResponseEntity<GruposAlumnado> addGruposAlumnado(@RequestBody GruposAlumnado gruposAlumnado) {
        GruposAlumnado addedGrupo = gruposAlumnadoService.addGruposAlumnado(gruposAlumnado);
        return new ResponseEntity<>(addedGrupo, HttpStatus.OK);
    }

    @PutMapping("/gruposalumnado/{id}") //Modifica un grupo
    public ResponseEntity<GruposAlumnado> modifyGruposAlumnado(@PathVariable long id, @RequestBody GruposAlumnado newGruposAlumnado) {
        GruposAlumnado grupo = gruposAlumnadoService.modifyGruposAlumnado(id, newGruposAlumnado);
        return new ResponseEntity<>(grupo, HttpStatus.OK);
    }

    @DeleteMapping("/gruposalumnado/{id}") //Borra un grupo por id
    public ResponseEntity<Response> deleteGruposAlumnado(@PathVariable("id") long id) {
        gruposAlumnadoService.deleteGruposAlumnado(id);
        return new ResponseEntity<>(Response.noErrorResponse(), HttpStatus.OK);
    }

    @ExceptionHandler(proyecto.accesoadatos.proyecto.exception.GruposAlumnadoNotFoundException.class)
    @ResponseBody
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public ResponseEntity<Response> handleException(proyecto.accesoadatos.proyecto.exception.GruposAlumnadoNotFoundException gnfe) {
        Response response = Response.errorResonse(NOT_FOUND, gnfe.getMessage());
        return new ResponseEntity<>(response, HttpStatus.NOT_FOUND);
    }
}