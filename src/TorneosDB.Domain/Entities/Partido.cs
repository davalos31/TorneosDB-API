namespace TorneosDB.Domain.Entities;

public class Partido
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public int? IdTorneoFase { get; set; }
    public int? IdCategoria { get; set; }
    public int IdEquipoLocal { get; set; }
    public int IdEquipoVisitante { get; set; }
    public DateTime FechaHora { get; set; }
    public int? Jornada { get; set; }
    public bool EsIdaVuelta { get; set; }
    public bool EsPartidoVuelta { get; set; }
    public int? IdPartidoIda { get; set; }
    public int? IdCancha { get; set; }
    public string? UbicacionAlternativa { get; set; }
    public int? GolesLocal { get; set; }
    public int? GolesVisitante { get; set; }
    public int? GolesLocalProrroga { get; set; }
    public int? GolesVisitanteProrroga { get; set; }
    public bool HuboPenales { get; set; }
    public int? GolesLocalPenales { get; set; }
    public int? GolesVisitantePenales { get; set; }
    public string Estado { get; set; }
    public int? MinutoActual { get; set; }
    public string? TiempoActual { get; set; }
    public DateTime? HoraInicioReal { get; set; }
    public DateTime? HoraFinReal { get; set; }
    public bool EsWo { get; set; }
    public int? IdEquipoGanadorWo { get; set; }
    public int? IdEquipoAusente { get; set; }
    public string? MotivoWo { get; set; }
    public int? IdArbitroPrincipal { get; set; }
    public int? IdArbitroAsistente1 { get; set; }
    public int? IdArbitroAsistente2 { get; set; }
    public int? IdCuartoArbitro { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime FechaModificacion { get; set; }
    public int? IdUsuarioModificacion { get; set; }
    public bool Activo { get; set; }
    public string Metadata { get; set; }
    public virtual ActasPartido ActasPartido { get; set; }
    public virtual AsistenciasPartido AsistenciasPartido { get; set; }
    public virtual Convocatoria Convocatoria { get; set; }
    public virtual Multa Multa { get; set; }
    public virtual Notificacion Notificacion { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual PartidosEvento PartidosEvento { get; set; }
    public virtual PartidosReprogramacion PartidosReprogramacion { get; set; }
    public virtual PenalesTanda PenalesTanda { get; set; }
    public virtual Suspension Suspension { get; set; }
    public virtual WoDocumentosSoporte WoDocumentosSoporte { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<TorneosFas> TorneosFass { get; set; } = new List<TorneosFas>();
    public virtual ICollection<TorneosCategoria> TorneosCategorias { get; set; } = new List<TorneosCategoria>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Cancha> Canchas { get; set; } = new List<Cancha>();
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
}