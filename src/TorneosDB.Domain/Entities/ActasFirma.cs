namespace TorneosDB.Domain.Entities;

public class ActasFirma
{
    public int Id { get; set; }
    public int IdActa { get; set; }
    public int IdUsuario { get; set; }
    public string RolFirmante { get; set; }
    public string? FirmaUrl { get; set; }
    public DateTime FechaFirma { get; set; }
    public string? IpFirma { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<ActasPartido> ActasPartidos { get; set; } = new List<ActasPartido>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}