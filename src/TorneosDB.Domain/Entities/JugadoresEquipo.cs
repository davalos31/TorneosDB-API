namespace TorneosDB.Domain.Entities;

public class JugadoresEquipo
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdJugador { get; set; }
    public int IdEquipo { get; set; }
    public int? NumeroCamiseta { get; set; }
    public string? Posicion { get; set; }
    public bool EsCapitan { get; set; }
    public string Estado { get; set; }
    public DateTime FechaInicio { get; set; }
    public DateTime? FechaFin { get; set; }
    public string? MotivoFin { get; set; }
    public bool Activo { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
}