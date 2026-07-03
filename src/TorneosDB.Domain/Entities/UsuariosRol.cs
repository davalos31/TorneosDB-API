namespace TorneosDB.Domain.Entities;

public class UsuariosRol
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdUsuario { get; set; }
    public int IdRol { get; set; }
    public int? IdTorneo { get; set; }
    public int? IdEquipo { get; set; }
    public DateTime FechaAsignacion { get; set; }
    public DateTime FechaInicio { get; set; }
    public DateTime? FechaFin { get; set; }
    public string Estado { get; set; }
    public int? IdUsuarioAsignador { get; set; }
    public string? MotivoCambio { get; set; }
    public DateTime FechaModificacion { get; set; }
    public string Metadata { get; set; }
    public bool Activo { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<TiposRol> TiposRols { get; set; } = new List<TiposRol>();
}