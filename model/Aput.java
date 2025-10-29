import java.util.Date;

public class Aput {
    private int idAput;
    private int idUsuario;
    private int idLugar;
    private int cantidad;
    private Date fecha_Obtencion;

    public Aput() {}

    public Aput(int idAput, int idUsuario, int idLugar, int cantidad, Date fecha_Obtencion) {
        this.idAput = idAput;
        this.idUsuario = idUsuario;
        this.idLugar = idLugar;
        this.cantidad = cantidad;
        this.fecha_Obtencion = fecha_Obtencion;
    }

    public int getIdAput() { return idAput; }
    public void setIdAput(int idAput) { this.idAput = idAput; }

    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }

    public int getIdLugar() { return idLugar; }
    public void setIdLugar(int idLugar) { this.idLugar = idLugar; }

    public int getCantidad() { return cantidad; }
    public void setCantidad(int cantidad) { this.cantidad = cantidad; }

    public Date getFecha_Obtencion() { return fecha_Obtencion; }
    public void setFecha_Obtencion(Date fecha_Obtencion) { this.fecha_Obtencion = fecha_Obtencion; }
}