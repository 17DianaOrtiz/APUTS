import java.util.Date;

public class Inscripcion {
    private int idInscripcion;
    private int idUsuario;
    private int idLugar;
    private Date fechaInscripcion;

    public Inscripcion() {}

    public Inscripcion(int idInscripcion, int idUsuario, int idLugar, Date fechaInscripcion) {
        this.idInscripcion = idInscripcion;
        this.idUsuario = idUsuario;
        this.idLugar = idLugar;
        this.fechaInscripcion = fechaInscripcion;
    }

    public int getIdInscripcion() { return idInscripcion; }
    public void setIdInscripcion(int idInscripcion) { this.idInscripcion = idInscripcion; }

    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }

    public int getIdLugar() { return idLugar; }
    public void setIdLugar(int idLugar) { this.idLugar = idLugar; }

    public Date getFechaInscripcion() { return fechaInscripcion; }
    public void setFechaInscripcion(Date fechaInscripcion) { this.fechaInscripcion = fechaInscripcion; }
}