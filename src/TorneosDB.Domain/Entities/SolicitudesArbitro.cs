namespace TorneosDB.Domain.Entities;

public class SolicitudesArbitro
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdUsuario { get; set; }
    public string? AniosExperiencia { get; set; }
    public string DeportesArbitra { get; set; }
    public string? DisponibilidadHoraria { get; set; }
    public string? Motivo { get; set; }
    public string Estado { get; set; }
    public DateTime? FechaAprobacion { get; set; }
    public int? IdUsuarioAprobador { get; set; }
    public string? MotivoRechazo { get; set; }
    public string? ComentariosAprobacion { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime FechaModificacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}