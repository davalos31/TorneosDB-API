namespace TorneosDB.Domain.Entities;

public class TiposRol
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public int NivelJerarquia { get; set; }
    public bool EsRolBase { get; set; }
    public bool Activo { get; set; }
    public virtual RolesPermiso RolesPermiso { get; set; }
    public virtual UsuariosRol UsuariosRol { get; set; }
}