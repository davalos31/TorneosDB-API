namespace TorneosDB.Domain.Entities;

public class WoDocumentosSoporte
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdPartido { get; set; }
    public string ArchivoUrl { get; set; }
    public string? ArchivoNombre { get; set; }
    public string? ArchivoTipo { get; set; }
    public long? ArchivoTamanoBytes { get; set; }
    public string? Descripcion { get; set; }
    public DateTime FechaCarga { get; set; }
    public int? IdUsuarioCarga { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}