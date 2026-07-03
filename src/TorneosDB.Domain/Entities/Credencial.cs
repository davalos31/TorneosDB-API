namespace TorneosDB.Domain.Entities;

public class Credencial
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public int IdJugador { get; set; }
    public int? IdEquipo { get; set; }
    public string? CodigoQr { get; set; }
    public string? PdfUrl { get; set; }
    public string? PlantillaUtilizada { get; set; }
    public int Version { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaGeneracion { get; set; }
    public DateTime? FechaExpiracion { get; set; }
    public int? IdUsuarioGenerador { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
}