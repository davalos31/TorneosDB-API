namespace TorneosDB.Domain.Entities;

public class MultasHistorialPago
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdMulta { get; set; }
    public int IdMetodoPago { get; set; }
    public decimal MontoPagado { get; set; }
    public string Moneda { get; set; }
    public DateTime FechaPago { get; set; }
    public string? CodigoTransaccion { get; set; }
    public string? ComprobanteUrl { get; set; }
    public bool ComprobanteVerificado { get; set; }
    public DateTime? FechaVerificacion { get; set; }
    public int? IdUsuarioVerificacion { get; set; }
    public string Estado { get; set; }
    public string? MotivoRechazo { get; set; }
    public int? IdUsuarioPago { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Multa> Multas { get; set; } = new List<Multa>();
    public virtual ICollection<MetodosPago> MetodosPagos { get; set; } = new List<MetodosPago>();
}