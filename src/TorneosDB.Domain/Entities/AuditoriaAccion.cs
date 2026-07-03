namespace TorneosDB.Domain.Entities;

public class AuditoriaAccion
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int? IdUsuario { get; set; }
    public string? EmailUsuario { get; set; }
    public string TipoAccion { get; set; }
    public string Modulo { get; set; }
    public string EntidadAfectada { get; set; }
    public int? IdEntidad { get; set; }
    public string? DatosAnteriores { get; set; }
    public string? DatosNuevos { get; set; }
    public string? IpAddress { get; set; }
    public string? UserAgent { get; set; }
    public string? Ubicacion { get; set; }
    public DateTime FechaAccion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}