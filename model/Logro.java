import java.util.Date;

public class Logro {
    private int idLogro;
    private int idUsuario;
    private String nombre;
    private String descripcion;
    private Date fechaObtencion;

    public Logro() {}

    public Logro(int idLogro, int idUsuario, String nombre, String descripcion, Date fechaObtencion) {
        this.idLogro = idLogro;
        this.idUsuario = idUsuario;
        this.nombre = nombre;
        this.descripcion = descripcion;
        this.fechaObtencion = fechaObtencion;
    }

    public int getIdLogro() { return idLogro; }
    public void setIdLogro(int idLogro) { this.idLogro = idLogro; }

    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public Date getFechaObtencion() { return fechaObtencion; }
    public void setFechaObtencion(Date fechaObtencion) { this.fechaObtencion = fechaObtencion; }
}