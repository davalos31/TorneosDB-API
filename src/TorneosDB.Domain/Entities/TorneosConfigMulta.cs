namespace TorneosDB.Domain.Entities;

public class TorneosConfigMulta
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public int IdTipoMulta { get; set; }
    public decimal Monto { get; set; }
    public string Moneda { get; set; }
    public string? Descripcion { get; set; }
    public bool AplicaAutomaticamente { get; set; }
    public string? TriggerAutomatico { get; set; }
    public string? CondicionesAplicacion { get; set; }
    public int PlazoPagoDias { get; set; }
    public DateTime FechaCreacion { get; set; }
    public bool Activo { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<TiposMulta> TiposMultas { get; set; } = new List<TiposMulta>();
}