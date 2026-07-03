namespace TorneosDB.Domain.Entities;

public class ReglasSuspension
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public string TipoTarjeta { get; set; }
    public int CantidadTarjetas { get; set; }
    public int PartidosSuspension { get; set; }
    public bool AplicaAcumulado { get; set; }
    public bool ReiniciaAlCumplir { get; set; }
    public string? Descripcion { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaCreacion { get; set; }
    public int? IdUsuarioCreacion { get; set; }
    public string Metadata { get; set; }
    public virtual Suspension Suspension { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}