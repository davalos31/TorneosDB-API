namespace TorneosDB.Domain.Entities;

public class DispositivosUsuario
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdUsuario { get; set; }
    public string DeviceId { get; set; }
    public string? DeviceName { get; set; }
    public string? DeviceType { get; set; }
    public string? Os { get; set; }
    public string? Browser { get; set; }
    public string? RefreshToken { get; set; }
    public DateTime? TokenExpiracion { get; set; }
    public string? IpAddress { get; set; }
    public string? UbicacionAproximada { get; set; }
    public bool Confiable { get; set; }
    public DateTime? FechaMarcadoConfiable { get; set; }
    public DateTime FechaUltimaActividad { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime? FechaCierreSesion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}