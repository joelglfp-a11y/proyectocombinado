package proyecto.accesoadatos.proyecto.domain;

import jakarta.persistence.*;
import java.time.LocalDate;


@Entity
@Table(name="Calendario")
public class Calendario {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name="id_calendario")
    private long id_calendario;
    @Column(name="fecha")
    private LocalDate fecha;
    @Column(name="motivo")
    private String motivo;


    public Calendario(){
        fecha=LocalDate.now();
    }

    public Calendario(LocalDate fecha, String motivo) {
        this.fecha = fecha;
        this.motivo = motivo;
    }

    @Override
    public String toString() {
        return "Calendario{" +
                "id_calendario=" + id_calendario +
                ", fecha=" + fecha +
                ", motivo=" + motivo +
                '}';
    }

    public long getId_calendario() {
        return id_calendario;
    }

    public void setId_calendario(long id_calendario) {
        this.id_calendario = id_calendario;
    }

    public LocalDate getFecha() {
        return fecha;
    }

    public void setFecha(LocalDate fecha) {
        this.fecha = fecha;
    }

    public String getMotivo() {
        return motivo;
    }

    public void setMotivo(String motivo) {
        this.motivo = motivo;
    }
}