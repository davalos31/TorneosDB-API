namespace TorneosDB.Domain.Entities;

public class RecuperacionesContrasena
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdUsuario { get; set; }
    public string CodigoOtp { get; set; }
    public DateTime FechaExpiracion { get; set; }
    public string Metodo { get; set; }
    public string Destino { get; set; }
    public bool Usado { get; set; }
    public DateTime? FechaUso { get; set; }
    public string? IpUso { get; set; }
    public string? UserAgent { get; set; }
    public int Intentos { get; set; }
    public DateTime FechaSolicitud { get; set; }
    public string? IpSolicitud { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}