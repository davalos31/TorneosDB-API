namespace TorneosDB.Domain.Entities;

public class PartidosReprogramacion
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdPartido { get; set; }
    public int? IdMotivo { get; set; }
    public DateTime FechaHoraOriginal { get; set; }
    public DateTime FechaHoraNueva { get; set; }
    public int? IdUsuarioSolicitud { get; set; }
    public DateTime FechaSolicitud { get; set; }
    public string? MotivoDetallado { get; set; }
    public bool RequiereAprobacion { get; set; }
    public string Estado { get; set; }
    public int? IdUsuarioAprobacion { get; set; }
    public DateTime? FechaAprobacion { get; set; }
    public string? MotivoRechazo { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
    public virtual ICollection<MotivosReprogramacion> MotivosReprogramacions { get; set; } = new List<MotivosReprogramacion>();
}