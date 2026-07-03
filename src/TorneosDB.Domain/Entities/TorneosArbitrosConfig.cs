namespace TorneosDB.Domain.Entities;

public class TorneosArbitrosConfig
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public int IdUsuarioArbitro { get; set; }
    public int MaxPartidosPorDia { get; set; }
    public int? MaxPartidosPorSemana { get; set; }
    public string? RolesAsignados { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaAsignacion { get; set; }
    public int? IdUsuarioAsignador { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}