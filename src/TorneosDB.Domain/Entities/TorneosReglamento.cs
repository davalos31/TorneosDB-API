namespace TorneosDB.Domain.Entities;

public class TorneosReglamento
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public string Titulo { get; set; }
    public string Version { get; set; }
    public DateTime FechaVigencia { get; set; }
    public string ArchivoUrl { get; set; }
    public int? VersionAnteriorId { get; set; }
    public string? NotasCambios { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaCarga { get; set; }
    public int? IdUsuarioCarga { get; set; }
    public string Metadata { get; set; }
    public virtual TorneosReglamento TorneosReglamento { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<TorneosReglamento> TorneosReglamentos { get; set; } = new List<TorneosReglamento>();
}