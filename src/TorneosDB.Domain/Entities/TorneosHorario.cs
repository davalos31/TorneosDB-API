namespace TorneosDB.Domain.Entities;

public class TorneosHorario
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public int DiaSemana { get; set; }
    public TimeSpan HoraInicio { get; set; }
    public TimeSpan HoraFin { get; set; }
    public int? DuracionPartido { get; set; }
    public int TiempoEntrePartidos { get; set; }
    public int MaxPartidosSimultaneos { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaCreacion { get; set; }
    public int? IdUsuarioCreacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
}