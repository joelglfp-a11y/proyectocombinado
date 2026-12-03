package proyecto.accesoadatos.proyecto.domain;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.persistence.*;
import org.hibernate.annotations.JdbcTypeCode;

import java.sql.Types;

@Entity
@Table(name="Profesor")
public class Profesor {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_profesor")
    private long id_profesor;
    @Column(name = "usuario")
    private String usuario;
    @JsonProperty(access = JsonProperty.Access.WRITE_ONLY)
    @Column(name = "contrasenya", length = 255)
    private String contrasenya;
    @Column(name = "nombre")
    private String nombre;
    @Column(name = "apellidos")
    private String apellidos;
    @Column(name = "dni")
    private String dni;
    @Column(name = "cp")
    private String cp;
    @Column(name = "localidad")
    private String localidad;
    @Column(name = "telefono")
    private String telefono;
    @Column(name = "direccion")
    private String direccion;
    @Column(name = "cuerpo")
    private String cuerpo;
    @Column(name = "especialidad")
    private String especialidad;
    @Column(name = "departamento")
    private String departamento;
    @JsonIgnore
    @Lob
    @JdbcTypeCode(Types.LONGVARBINARY)
    @Column(name = "foto_perfil", length = 16777215)
    private byte[] fotoPerfil;
    @JsonIgnore
    @Column(name = "foto_content_type", length = 50)
    private String fotoContentType;
    @Column(name = "administrador", nullable = false)
    private boolean administrador;

    public Profesor() {
    }

    public Profesor(String usuario, String contrasenya, String nombre, String apellidos, String dni, String cp, String localidad, String telefono, String direccion, String cuerpo, String especialidad, String departamento) {
        this.usuario = usuario;
        this.contrasenya = contrasenya;
        this.nombre = nombre;
        this.apellidos = apellidos;
        this.dni = dni;
        this.cp = cp;
        this.localidad = localidad;
        this.telefono = telefono;
        this.direccion = direccion;
        this.cuerpo = cuerpo;
        this.especialidad = especialidad;
        this.departamento = departamento;
    }

    @Override
    public String toString() {
        return "Profesor{" +
                "id_profesor=" + id_profesor +
                ", usuario='" + usuario + '\'' +
                ", contrasenya='" + contrasenya + '\'' +
                ", nombre='" + nombre + '\'' +
                ", apellidos='" + apellidos + '\'' +
                ", dni='" + dni + '\'' +
                ", cp='" + cp + '\'' +
                ", localidad='" + localidad + '\'' +
                ", telefono='" + telefono + '\'' +
                ", direccion='" + direccion + '\'' +
                ", cuerpo='" + cuerpo + '\'' +
                ", especialidad='" + especialidad + '\'' +
                ", departamento='" + departamento + '\'' +
                ", administrador=" + administrador +
                '}';
    }

    public long getId_profesor() {
        return id_profesor;
    }

    public void setId_profesor(long id_profesor) {
        this.id_profesor = id_profesor;
    }

    public String getUsuario() {
        return usuario;
    }

    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    public String getContrasenya() {
        return contrasenya;
    }

    public void setContrasenya(String contrasenya) {
        this.contrasenya = contrasenya;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getApellidos() {
        return apellidos;
    }

    public void setApellidos(String apellidos) {
        this.apellidos = apellidos;
    }

    public String getDni() {
        return dni;
    }

    public void setDni(String dni) {
        this.dni = dni;
    }

    public String getCp() {
        return cp;
    }

    public void setCp(String cp) {
        this.cp = cp;
    }

    public String getLocalidad() {
        return localidad;
    }

    public void setLocalidad(String localidad) {
        this.localidad = localidad;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public String getCuerpo() {
        return cuerpo;
    }

    public void setCuerpo(String cuerpo) {
        this.cuerpo = cuerpo;
    }

    public String getEspecialidad() {
        return especialidad;
    }

    public void setEspecialidad(String especialidad) {
        this.especialidad = especialidad;
    }

    public String getDepartamento() {
        return departamento;
    }

    public void setDepartamento(String departamento) {
        this.departamento = departamento;
    }

    public byte[] getFotoPerfil() {
        return fotoPerfil;
    }

    public void setFotoPerfil(byte[] fotoPerfil) {
        this.fotoPerfil = fotoPerfil;
    }

    public String getFotoContentType() {
        return fotoContentType;
    }

    public void setFotoContentType(String fotoContentType) {
        this.fotoContentType = fotoContentType;
    }

    public boolean isAdministrador() {
        return administrador;
    }

    public void setAdministrador(boolean administrador) {
        this.administrador = administrador;
    }
}