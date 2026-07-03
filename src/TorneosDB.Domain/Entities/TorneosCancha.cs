namespace TorneosDB.Domain.Entities;

public class TorneosCancha
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public int IdCancha { get; set; }
    public int? CapacidadAsignada { get; set; }
    public string? HorariosConfiguracion { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaAsignacion { get; set; }
    public int? IdUsuarioAsignacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Cancha> Canchas { get; set; } = new List<Cancha>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
}