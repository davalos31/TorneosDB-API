namespace TorneosDB.Domain.Entities;

public class ActasPartido
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdPartido { get; set; }
    public int MarcadorFinalLocal { get; set; }
    public int MarcadorFinalVisitante { get; set; }
    public string? Observaciones { get; set; }
    public string? Incidencias { get; set; }
    public string? PdfUrl { get; set; }
    public string Estado { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime? FechaCierre { get; set; }
    public int? IdUsuarioCreacion { get; set; }
    public string Metadata { get; set; }
    public virtual ActasFirma ActasFirma { get; set; }
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}