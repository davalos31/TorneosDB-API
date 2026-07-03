namespace TorneosDB.Domain.Entities;

public class TorneosFas
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public int IdFaseCatalogo { get; set; }
    public string Nombre { get; set; }
    public int Orden { get; set; }
    public string? LetraGrupo { get; set; }
    public DateTime? FechaInicio { get; set; }
    public DateTime? FechaFin { get; set; }
    public string Estado { get; set; }
    public bool EstaActiva { get; set; }
    public string Metadata { get; set; }
    public bool Activo { get; set; }
    public virtual EquiposTorneo EquiposTorneo { get; set; }
    public virtual EstadisticasEquiposTorneo EstadisticasEquiposTorneo { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<FasesTorneoCatalogo> FasesTorneoCatalogos { get; set; } = new List<FasesTorneoCatalogo>();
}