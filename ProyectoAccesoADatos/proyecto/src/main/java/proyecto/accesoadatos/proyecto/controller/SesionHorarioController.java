package proyecto.accesoadatos.proyecto.controller;

import proyecto.accesoadatos.proyecto.domain.SesionHorario;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Set;

import static proyecto.accesoadatos.proyecto.controller.Response.NOT_FOUND;

@RestController
public class SesionHorarioController {

    @Autowired
    private proyecto.accesoadatos.proyecto.service.SesionHorarioService sesionHorarioService;

    @GetMapping("/sesionhorarios") //Muestra todas las sesiones
    public ResponseEntity<Set<SesionHorario>> getSesionHorarios() {
        Set<SesionHorario> sesiones = sesionHorarioService.findAll();
        return new ResponseEntity<>(sesiones, HttpStatus.OK);
    }

    @GetMapping("/sesionhorarios/{id}") //Busca por id
    public ResponseEntity<SesionHorario> getSesionHorario(@PathVariable("id") long id) {
        SesionHorario sesion = sesionHorarioService.findById(id)
                .orElseThrow(() -> new proyecto.accesoadatos.proyecto.exception.SesionHorarioNotFoundException(id));
        return new ResponseEntity<>(sesion, HttpStatus.OK);
    }

    //sesionhorariosbygrupo?idGrupo=1
    @GetMapping("/sesionhorariosbygrupo") //Busca por grupo
    public ResponseEntity<Set<SesionHorario>> getSesionHorariosByGrupo(@RequestParam("idGrupo") long idGrupo) {
        Set<SesionHorario> sesiones = sesionHorarioService.buscarPorGrupo(idGrupo);
        return new ResponseEntity<>(sesiones, HttpStatus.OK);
    }

    //sesionhorariosbyprofesor?idProfesor=1
    @GetMapping("/sesionhorariosbyprofesor") //Busca por profesor
    public ResponseEntity<Set<SesionHorario>> getSesionHorariosByProfesor(@RequestParam("idProfesor") long idProfesor) {
        Set<SesionHorario> sesiones = sesionHorarioService.buscarPorProfesor(idProfesor);
        return new ResponseEntity<>(sesiones, HttpStatus.OK);
    }

    //sesionhorariosbydia?diaSemana=lunes
    @GetMapping("/sesionhorariosbydia") //Busca por día de la semana
    public ResponseEntity<Set<SesionHorario>> getSesionHorariosByDia(@RequestParam("diaSemana") String diaSemana) {
        Set<SesionHorario> sesiones = sesionHorarioService.buscarPorDiaSemana(diaSemana);
        return new ResponseEntity<>(sesiones, HttpStatus.OK);
    }

    // {"id_grupo": 1, "id_profesor": 1, "hora_inicio": "08:00", "hora_fin": "09:00", "dia_semana": "lunes"}
    @PostMapping("/sesionhorarios") //Añade una sesión
    public ResponseEntity<SesionHorario> addSesionHorario(@RequestBody SesionHorario sesionHorario) {
        SesionHorario addedSesion = sesionHorarioService.addSesionHorario(sesionHorario);
        return new ResponseEntity<>(addedSesion, HttpStatus.OK);
    }

    @PutMapping("/sesionhorarios/{id}") //Modifica una sesión
    public ResponseEntity<SesionHorario> modifySesionHorario(@PathVariable long id, @RequestBody SesionHorario newSesionHorario) {
        SesionHorario sesion = sesionHorarioService.modifySesionHorario(id, newSesionHorario);
        return new ResponseEntity<>(sesion, HttpStatus.OK);
    }

    @DeleteMapping("/sesionhorarios/{id}") //Borra una sesión por id
    public ResponseEntity<Response> deleteSesionHorario(@PathVariable("id") long id) {
        sesionHorarioService.deleteSesionHorario(id);
        return new ResponseEntity<>(Response.noErrorResponse(), HttpStatus.OK);
    }

    @ExceptionHandler(proyecto.accesoadatos.proyecto.exception.SesionHorarioNotFoundException.class)
    @ResponseBody
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public ResponseEntity<Response> handleException(proyecto.accesoadatos.proyecto.exception.SesionHorarioNotFoundException snfe) {
        Response response = Response.errorResonse(NOT_FOUND, snfe.getMessage());
        return new ResponseEntity<>(response, HttpStatus.NOT_FOUND);
    }
}