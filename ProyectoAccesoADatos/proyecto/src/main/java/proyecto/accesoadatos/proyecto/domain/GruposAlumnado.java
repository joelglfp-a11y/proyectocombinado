package proyecto.accesoadatos.proyecto.domain;

import jakarta.persistence.*;

import java.time.LocalDate;


@Entity
@Table(name="GruposAlumnado")
public class GruposAlumnado {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_gruposAlumnado")
    private long id_gruposAlumnado;
    @Column(name = "id_profesor")
    private long id_profesor;

    public GruposAlumnado() {
    }

    public GruposAlumnado(long id_profesor) {
        this.id_profesor = id_profesor;
    }

    @Override
    public String toString() {
        return "GruposAlumnado{" +
                "id_gruposAlumnado=" + id_gruposAlumnado +
                ", id_profesor=" + id_profesor +
                '}';
    }

    public long getId_gruposAlumnado() {
        return id_gruposAlumnado;
    }

    public void setId_gruposAlumnado(long id_gruposAlumnado) {
        this.id_gruposAlumnado = id_gruposAlumnado;
    }

    public long getId_profesor() {
        return id_profesor;
    }

    public void setId_profesor(long id_profesor) {
        this.id_profesor = id_profesor;
    }

}