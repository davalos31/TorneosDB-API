namespace TorneosDB.Domain.Entities;

public class TorneosCategoria
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public string Nombre { get; set; }
    public int? EdadMinima { get; set; }
    public int? EdadMaxima { get; set; }
    public string? GeneroPermitido { get; set; }
    public int? IdFormato { get; set; }
    public DateTime? FechaInicio { get; set; }
    public DateTime? FechaFin { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaCreacion { get; set; }
    public int? IdUsuarioCreacion { get; set; }
    public string Metadata { get; set; }
    public virtual EquiposTorneo EquiposTorneo { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<TiposFormatoTorneo> TiposFormatoTorneos { get; set; } = new List<TiposFormatoTorneo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}