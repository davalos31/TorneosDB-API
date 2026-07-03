namespace TorneosDB.Domain.Entities;

public class TorneosSorteo
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public string TipoSorteo { get; set; }
    public string Resultado { get; set; }
    public DateTime FechaSorteo { get; set; }
    public int? IdUsuarioEjecuta { get; set; }
    public string? SemillaAleatoria { get; set; }
    public bool Anulado { get; set; }
    public string? MotivoAnulacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
}