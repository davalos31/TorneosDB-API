namespace TorneosDB.Domain.Entities;

public class TorneosConfigCrucesGrupo
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public int PosicionLocal { get; set; }
    public string? LetraGrupoLocal { get; set; }
    public int PosicionVisitante { get; set; }
    public string? LetraGrupoVisitante { get; set; }
    public string FaseEliminatoria { get; set; }
    public int NumeroLlave { get; set; }
    public string TipoCruce { get; set; }
    public DateTime FechaCreacion { get; set; }
    public bool Activo { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
}