namespace TorneosDB.Domain.Entities;

public class ConfiguracionPrivacidad
{
    public int Id { get; set; }
    public int IdUsuario { get; set; }
    public bool MostrarEstadisticas { get; set; }
    public bool MostrarHistorialTorneos { get; set; }
    public bool MostrarLogros { get; set; }
    public bool MostrarContacto { get; set; }
    public bool MostrarEdad { get; set; }
    public bool MostrarUbicacion { get; set; }
    public bool PerfilPublicoVisible { get; set; }
    public DateTime FechaModificacion { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}