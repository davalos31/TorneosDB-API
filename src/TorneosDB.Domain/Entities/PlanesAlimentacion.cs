namespace TorneosDB.Domain.Entities;

public class PlanesAlimentacion
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdJugador { get; set; }
    public int Version { get; set; }
    public decimal? PesoKg { get; set; }
    public decimal? AlturaCm { get; set; }
    public string? ObjetivoDeportivo { get; set; }
    public string? RestriccionesAlimentarias { get; set; }
    public int? IdDeporte { get; set; }
    public int? CaloriasDiarias { get; set; }
    public string? Macros { get; set; }
    public string? ComidasDiarias { get; set; }
    public string? PdfUrl { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime FechaModificacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Deport> Deports { get; set; } = new List<Deport>();
}