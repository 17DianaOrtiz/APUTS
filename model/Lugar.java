import java.util.Date;

public class Lugar {
    private int idLugar;
    private String nombre;
    private String descripcion;
    private String categoria;
    private String ubicacion;
    private int aputsValor;
    private Date fecha;

    public Lugar() {}

    public Lugar(int idLugar, String nombre, String descripcion, String categoria,
                 String ubicacion, int aputsValor, Date fecha) {
        this.idLugar = idLugar;
        this.nombre = nombre;
        this.descripcion = descripcion;
        this.categoria = categoria;
        this.ubicacion = ubicacion;
        this.aputsValor = aputsValor;
        this.fecha = fecha;
    }

    public int getIdLugar() { return idLugar; }
    public void setIdLugar(int idLugar) { this.idLugar = idLugar; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public String getCategoria() { return categoria; }
    public void setCategoria(String categoria) { this.categoria = categoria; }

    public String getUbicacion() { return ubicacion; }
    public void setUbicacion(String ubicacion) { this.ubicacion = ubicacion; }

    public int getAputsValor() { return aputsValor; }
    public void setAputsValor(int aputsValor) { this.aputsValor = aputsValor; }

    public Date getFecha() { return fecha; }
    public void setFecha(Date fecha) { this.fecha = fecha; }
}