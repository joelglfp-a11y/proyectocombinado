package proyecto.accesoadatos.proyecto.domain;

import jakarta.persistence.*;

@Entity
@Table(name="SesionHorario")
public class SesionHorario {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_sesionHorario")
    private long id_sesionHorario;
    @Column(name = "id_grupo")
    private long id_grupo;
    @Column(name = "id_profesor")
    private long id_profesor;
    @Column(name = "hora_inicio")
    private String hora_inicio;
    @Column(name = "hora_fin")
    private String hora_fin;
    @Column(name = "dia_semana")
    private String dia_semana;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_grupo", insertable = false, updatable = false)
    private GruposAlumnado gruposAlumnado;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_profesor", insertable = false, updatable = false)
    private Profesor profesor;

    public SesionHorario() {
    }

    public SesionHorario(long id_grupo, long id_profesor, String hora_inicio, String hora_fin, String dia_semana) {
        this.id_grupo = id_grupo;
        this.id_profesor = id_profesor;
        this.hora_inicio = hora_inicio;
        this.hora_fin = hora_fin;
        this.dia_semana = dia_semana;
    }

    @Override
    public String toString() {
        return "SesionHorario{" +
                "id_sesionHorario=" + id_sesionHorario +
                ", id_grupo=" + id_grupo +
                ", id_profesor=" + id_profesor +
                ", hora_inicio='" + hora_inicio + '\'' +
                ", hora_fin='" + hora_fin + '\'' +
                ", dia_semana='" + dia_semana + '\'' +
                '}';
    }

    public long getId_sesionHorario() {
        return id_sesionHorario;
    }

    public void setId_sesionHorario(long id_sesionHorario) {
        this.id_sesionHorario = id_sesionHorario;
    }

    public long getId_grupo() {
        return id_grupo;
    }

    public void setId_grupo(long id_grupo) {
        this.id_grupo = id_grupo;
    }

    public long getId_profesor() {
        return id_profesor;
    }

    public void setId_profesor(long id_profesor) {
        this.id_profesor = id_profesor;
    }

    public String getHora_inicio() {
        return hora_inicio;
    }

    public void setHora_inicio(String hora_inicio) {
        this.hora_inicio = hora_inicio;
    }

    public String getHora_fin() {
        return hora_fin;
    }

    public void setHora_fin(String hora_fin) {
        this.hora_fin = hora_fin;
    }

    public String getDia_semana() {
        return dia_semana;
    }

    public void setDia_semana(String dia_semana) {
        this.dia_semana = dia_semana;
    }

    public GruposAlumnado getGruposAlumnado() {
        return gruposAlumnado;
    }

    public void setGruposAlumnado(GruposAlumnado gruposAlumnado) {
        this.gruposAlumnado = gruposAlumnado;
    }

    public Profesor getProfesor() {
        return profesor;
    }

    public void setProfesor(Profesor profesor) {
        this.profesor = profesor;
    }
}