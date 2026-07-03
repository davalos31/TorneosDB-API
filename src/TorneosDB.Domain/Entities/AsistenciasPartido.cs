namespace TorneosDB.Domain.Entities;

public class AsistenciasPartido
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdPartido { get; set; }
    public int IdEquipo { get; set; }
    public DateTime FechaAsistencia { get; set; }
    public int? IdArbitro { get; set; }
    public string JugadoresPresentes { get; set; }
    public string? FirmaCapitanUrl { get; set; }
    public DateTime? FechaFirmaCapitan { get; set; }
    public string Estado { get; set; }
    public DateTime FechaCreacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}