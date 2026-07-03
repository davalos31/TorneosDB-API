namespace TorneosDB.Domain.Entities;

public class Permiso
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public string Modulo { get; set; }
    public string Accion { get; set; }
    public bool Activo { get; set; }
    public virtual RolesPermiso RolesPermiso { get; set; }
}