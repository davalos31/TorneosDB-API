namespace TorneosDB.Domain.Entities;

public class RolesPermiso
{
    public int Id { get; set; }
    public int IdRol { get; set; }
    public int IdPermiso { get; set; }
    public DateTime FechaAsignacion { get; set; }
    public int? IdUsuarioAsignador { get; set; }
    public bool Activo { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Permiso> Permisos { get; set; } = new List<Permiso>();
    public virtual ICollection<TiposRol> TiposRols { get; set; } = new List<TiposRol>();
}