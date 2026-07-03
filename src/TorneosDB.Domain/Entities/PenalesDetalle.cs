namespace TorneosDB.Domain.Entities;

public class PenalesDetalle
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTanda { get; set; }
    public int IdEquipo { get; set; }
    public int IdJugador { get; set; }
    public int NumeroOrden { get; set; }
    public bool Anotado { get; set; }
    public string? Resultado { get; set; }
    public DateTime FechaRegistro { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<PenalesTanda> PenalesTandas { get; set; } = new List<PenalesTanda>();
}