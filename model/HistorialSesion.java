import java.util.Date;

public class HistorialSesion {
    private int idHistorial;
    private int idUsuario;
    private Date fechaInicio;

    public HistorialSesion() {}

    public HistorialSesion(int idHistorial, int idUsuario, Date fechaInicio) {
        this.idHistorial = idHistorial;
        this.idUsuario = idUsuario;
        this.fechaInicio = fechaInicio;
    }

    public int getIdHistorial() { return idHistorial; }
    public void setIdHistorial(int idHistorial) { this.idHistorial = idHistorial; }

    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }

    public Date getFechaInicio() { return fechaInicio; }
    public void setFechaInicio(Date fechaInicio) { this.fechaInicio = fechaInicio; }
}