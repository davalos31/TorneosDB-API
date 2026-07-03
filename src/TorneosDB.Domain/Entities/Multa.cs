namespace TorneosDB.Domain.Entities;

public class Multa
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public int IdTipoMulta { get; set; }
    public int? IdEquipo { get; set; }
    public int? IdJugador { get; set; }
    public int? IdPartido { get; set; }
    public int? IdEvento { get; set; }
    public bool GeneradaAutomaticamente { get; set; }
    public decimal Monto { get; set; }
    public string Moneda { get; set; }
    public string Estado { get; set; }
    public DateTime? FechaLimitePago { get; set; }
    public DateTime FechaAplicacion { get; set; }
    public string? Descripcion { get; set; }
    public string? NotasInternas { get; set; }
    public int? IdUsuarioRegistro { get; set; }
    public DateTime FechaCreacion { get; set; }
    public string Metadata { get; set; }
    public virtual MultasHistorialPago MultasHistorialPago { get; set; }
    public virtual Notificacion Notificacion { get; set; }
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<TiposMulta> TiposMultas { get; set; } = new List<TiposMulta>();
    public virtual ICollection<PartidosEvento> PartidosEventos { get; set; } = new List<PartidosEvento>();
}