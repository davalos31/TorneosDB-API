namespace TorneosDB.Domain.Entities;

public class TiposNotificacion
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public string? Categoria { get; set; }
    public string Prioridad { get; set; }
    public bool Activo { get; set; }
    public virtual Notificacion Notificacion { get; set; }
    public virtual PreferenciasNotificacion PreferenciasNotificacion { get; set; }
}