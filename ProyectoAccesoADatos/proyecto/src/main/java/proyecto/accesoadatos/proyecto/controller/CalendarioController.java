package proyecto.accesoadatos.proyecto.controller;

import proyecto.accesoadatos.proyecto.domain.Calendario;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;


import java.time.LocalDate;
import java.util.Map;
import java.util.Set;

import static proyecto.accesoadatos.proyecto.controller.Response.NOT_FOUND;

@RestController
public class CalendarioController {

    @Autowired
    private proyecto.accesoadatos.proyecto.service.CalendarioService calendarioService;


    @GetMapping("/calendario") //Muestra los dias bloqueados
    public ResponseEntity<Set<Calendario>> getCalendarios() {
        Set<Calendario> calendarios = calendarioService.findAll();
        return new ResponseEntity<>(calendarios, HttpStatus.OK);
    }

    //calendariobyfechas?inicio=fecha1&fin=fecha2
    @GetMapping("/calendariobyfechas") //Muestra los dias bloqueados entre dos fechas
    public ResponseEntity<Set<Calendario>> getCalendarioByFechas(
            @RequestParam("inicio") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate inicio,
            @RequestParam("fin") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fin) {

        if (inicio.isAfter(fin))
            return new ResponseEntity<>(HttpStatus.BAD_REQUEST);

        Set<Calendario> calendarios = calendarioService.buscarPorFechas(inicio, fin);
        return new ResponseEntity<>(calendarios, HttpStatus.OK);
    }

    @GetMapping("/calendarios/{fecha}")
    public ResponseEntity<Set<Calendario>> getCalendario(
            @PathVariable("fecha") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha) {
        Set<Calendario> calendarios = calendarioService.buscarPorFecha(fecha);
        if (calendarios.isEmpty())
            throw new proyecto.accesoadatos.proyecto.exception.CalendarioNotFoundException(fecha);

        return new ResponseEntity<>(calendarios, HttpStatus.OK);
    }

    // {"fecha": "2026-10-10"}
    @PostMapping("/calendarios") //Bloquea un dia
    public ResponseEntity<Calendario> addCalendario(@RequestBody Calendario calendario) {
        Calendario addedCalendario = calendarioService.addCalendario(calendario);
        return new ResponseEntity<>(addedCalendario, HttpStatus.OK);
    }

    //calendariorango?inicio=2026-10-10&fin=2026-10-20
    @PostMapping("/calendariorango") //Bloquea un rango de dias
    public ResponseEntity<Set<?>> addCalendarioRango(
            @RequestParam("inicio") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate inicio,
            @RequestParam("fin") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fin,
            @RequestParam(value = "motivo", required = false, defaultValue = "Sin especificar")  String motivo)
    {

        if (inicio.isAfter(fin))
            return new ResponseEntity<>(HttpStatus.BAD_REQUEST);

        Set<Calendario> addedCalendarios = calendarioService.addCalendarioRango(inicio, fin, motivo);
        return ResponseEntity.status(HttpStatus.CREATED).body(addedCalendarios);    }

    @PutMapping("/calendarios/{id}")
    public ResponseEntity<Calendario> modifyCalendario(@PathVariable long id, @RequestBody Calendario newCalendario) {
        Calendario calendario = calendarioService.modifyCalendario(id, newCalendario);
        return new ResponseEntity<>(calendario, HttpStatus.OK);
    }


    @DeleteMapping("/calendarios/{fecha}") //Borra un bloqueo
    public ResponseEntity<Response> deleteCalendario(
            @PathVariable("fecha") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha) {
        calendarioService.deleteCalendario(fecha);
        return new ResponseEntity<>(Response.noErrorResponse(), HttpStatus.OK);
    }

    // calendariorango?inicio=2026-10-10&fin=2026-10-20
    @DeleteMapping("/calendariorango") //Borra un bloqueo en rango
    public ResponseEntity<Response> deleteCalendarioRango(
            @RequestParam("inicio") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate inicio,
            @RequestParam("fin") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fin) {

        if (inicio.isAfter(fin))
            return new ResponseEntity<>(HttpStatus.BAD_REQUEST);

        calendarioService.deleteCalendarioRango(inicio, fin);
        return new ResponseEntity<>(Response.noErrorResponse(), HttpStatus.OK);
    }

    @ExceptionHandler(proyecto.accesoadatos.proyecto.exception.CalendarioNotFoundException.class)
    @ResponseBody
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public ResponseEntity<Response> handleException(proyecto.accesoadatos.proyecto.exception.CalendarioNotFoundException pnfe) {
        Response response = Response.errorResonse(NOT_FOUND, pnfe.getMessage());
        return new ResponseEntity<>(response, HttpStatus.NOT_FOUND);
    }
}