namespace TorneosDB.Domain.Entities;

public class EstadisticasEquiposTorneo
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdEquipo { get; set; }
    public int IdTorneo { get; set; }
    public int? IdTorneoFase { get; set; }
    public int PartidosJugados { get; set; }
    public int PartidosGanados { get; set; }
    public int PartidosEmpatados { get; set; }
    public int PartidosPerdidos { get; set; }
    public int GolesFavor { get; set; }
    public int GolesContra { get; set; }
    public int? DiferenciaGoles { get; set; }
    public int Puntos { get; set; }
    public int TarjetasAmarillas { get; set; }
    public int TarjetasRojas { get; set; }
    public int? Posicion { get; set; }
    public string? RachaActual { get; set; }
    public DateTime FechaActualizacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<TorneosFas> TorneosFass { get; set; } = new List<TorneosFas>();
}