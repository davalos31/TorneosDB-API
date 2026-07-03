namespace TorneosDB.Domain.Entities;

public class Suspension
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdJugador { get; set; }
    public int IdTorneo { get; set; }
    public int? IdEquipo { get; set; }
    public string Tipo { get; set; }
    public int? PartidosSuspension { get; set; }
    public DateTime FechaInicio { get; set; }
    public DateTime? FechaFin { get; set; }
    public int? IdPartidoOrigen { get; set; }
    public int? IdEventoOrigen { get; set; }
    public string Motivo { get; set; }
    public int? IdReglaSuspension { get; set; }
    public string Estado { get; set; }
    public int PartidosCumplidos { get; set; }
    public DateTime FechaCreacion { get; set; }
    public int? IdUsuarioCreacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<PartidosEvento> PartidosEventos { get; set; } = new List<PartidosEvento>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<ReglasSuspension> ReglasSuspensions { get; set; } = new List<ReglasSuspension>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
}