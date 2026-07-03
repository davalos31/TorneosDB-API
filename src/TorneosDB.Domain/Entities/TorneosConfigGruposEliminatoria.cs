namespace TorneosDB.Domain.Entities;

public class TorneosConfigGruposEliminatoria
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public int NumeroGrupos { get; set; }
    public int EquiposPorGrupo { get; set; }
    public bool GruposIdaYVuelta { get; set; }
    public int EquiposClasificanPorGrupo { get; set; }
    public bool AplicaMejoresTerceros { get; set; }
    public int CantidadMejoresTerceros { get; set; }
    public int PuntosVictoria { get; set; }
    public int PuntosEmpate { get; set; }
    public int PuntosDerrota { get; set; }
    public string CriterioDesempateGrupos1 { get; set; }
    public string? CriterioDesempateGrupos2 { get; set; }
    public string? CriterioDesempateGrupos3 { get; set; }
    public string? CriterioDesempateGrupos4 { get; set; }
    public bool EliminatoriaIdaYVuelta { get; set; }
    public bool EliminatoriaGolVisitante { get; set; }
    public bool EliminatoriaPenales { get; set; }
    public bool TieneTercerLugar { get; set; }
    public string TipoSorteo { get; set; }
    public DateTime FechaCreacion { get; set; }
    public bool Activo { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
}