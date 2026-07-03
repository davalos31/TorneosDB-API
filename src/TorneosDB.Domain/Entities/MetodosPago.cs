namespace TorneosDB.Domain.Entities;

public class MetodosPago
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public bool RequiereComprobante { get; set; }
    public bool EsAutomatico { get; set; }
    public bool Activo { get; set; }
    public virtual MultasHistorialPago MultasHistorialPago { get; set; }
}