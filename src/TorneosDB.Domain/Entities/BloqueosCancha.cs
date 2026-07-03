namespace TorneosDB.Domain.Entities;

public class BloqueosCancha
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdCancha { get; set; }
    public DateTime FechaInicio { get; set; }
    public DateTime FechaFin { get; set; }
    public string Motivo { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaCreacion { get; set; }
    public int? IdUsuarioCreacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Cancha> Canchas { get; set; } = new List<Cancha>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}