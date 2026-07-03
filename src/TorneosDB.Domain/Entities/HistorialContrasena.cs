namespace TorneosDB.Domain.Entities;

public class HistorialContrasena
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdUsuario { get; set; }
    public string PasswordHash { get; set; }
    public string Salt { get; set; }
    public DateTime FechaCambio { get; set; }
    public string? IpCambio { get; set; }
    public string? UserAgent { get; set; }
    public bool CerroSesionDispositivos { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}