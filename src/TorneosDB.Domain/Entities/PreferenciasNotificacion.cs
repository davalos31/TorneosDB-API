namespace TorneosDB.Domain.Entities;

public class PreferenciasNotificacion
{
    public int Id { get; set; }
    public int IdUsuario { get; set; }
    public int IdTipoNotificacion { get; set; }
    public bool PushActivado { get; set; }
    public bool EmailActivado { get; set; }
    public bool SmsActivado { get; set; }
    public DateTime FechaModificacion { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<TiposNotificacion> TiposNotificacions { get; set; } = new List<TiposNotificacion>();
}