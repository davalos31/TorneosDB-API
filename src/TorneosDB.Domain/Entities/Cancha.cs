namespace TorneosDB.Domain.Entities;

public class Cancha
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Direccion { get; set; }
    public decimal? Latitud { get; set; }
    public decimal? Longitud { get; set; }
    public string? TipoSuperficie { get; set; }
    public int? CapacidadEspectadores { get; set; }
    public string? ServiciosDisponibles { get; set; }
    public string? HorarioFuncionamiento { get; set; }
    public string? ContactoNombre { get; set; }
    public string? ContactoTelefono { get; set; }
    public string? FotosUrl { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime FechaModificacion { get; set; }
    public int? IdUsuarioCreacion { get; set; }
    public string Metadata { get; set; }
    public virtual BloqueosCancha BloqueosCancha { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual TorneosCancha TorneosCancha { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}