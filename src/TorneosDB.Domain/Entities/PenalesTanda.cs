namespace TorneosDB.Domain.Entities;

public class PenalesTanda
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdPartido { get; set; }
    public int IdEquipoGanador { get; set; }
    public int GolesEquipoLocal { get; set; }
    public int GolesEquipoVisitante { get; set; }
    public bool HuboMuerteSubita { get; set; }
    public int NumeroRondas { get; set; }
    public DateTime FechaRegistro { get; set; }
    public string Metadata { get; set; }
    public virtual PenalesDetalle PenalesDetalle { get; set; }
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
}