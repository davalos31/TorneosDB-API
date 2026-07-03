namespace TorneosDB.Domain.Entities;

public class EstadisticasJugador
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdJugador { get; set; }
    public int IdEquipo { get; set; }
    public int IdTorneo { get; set; }
    public int PartidosJugados { get; set; }
    public int MinutosJugados { get; set; }
    public int Goles { get; set; }
    public int Asistencias { get; set; }
    public int Autogoles { get; set; }
    public int TarjetasAmarillas { get; set; }
    public int TarjetasRojas { get; set; }
    public int PenalesMarcados { get; set; }
    public int PenalesFallados { get; set; }
    public DateTime FechaActualizacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}