namespace TorneosDB.Domain.Entities;

public class PartidosEvento
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdPartido { get; set; }
    public int IdEquipo { get; set; }
    public int? IdJugador { get; set; }
    public string TipoEvento { get; set; }
    public int Minuto { get; set; }
    public string? Tiempo { get; set; }
    public string? Descripcion { get; set; }
    public int? IdJugadorSale { get; set; }
    public int? IdJugadorEntra { get; set; }
    public bool EsAutogol { get; set; }
    public bool EsPenal { get; set; }
    public int? IdJugadorAsistencia { get; set; }
    public DateTime FechaRegistro { get; set; }
    public int? IdUsuarioRegistro { get; set; }
    public string Metadata { get; set; }
    public virtual Multa Multa { get; set; }
    public virtual Suspension Suspension { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
}