namespace TorneosDB.Domain.Entities;

public class Convocatoria
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdPartido { get; set; }
    public int IdEquipo { get; set; }
    public DateTime FechaConvocatoria { get; set; }
    public int IdCapitan { get; set; }
    public string Titulares { get; set; }
    public string? Suplentes { get; set; }
    public string Estado { get; set; }
    public DateTime? FechaConfirmacion { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime FechaModificacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}