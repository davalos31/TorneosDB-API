namespace TorneosDB.Domain.Entities;

public class TorneosHistorialClonacion
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneoOrigen { get; set; }
    public int IdTorneoClonado { get; set; }
    public int IdUsuarioClonador { get; set; }
    public DateTime FechaClonacion { get; set; }
    public bool ClonEquipos { get; set; }
    public bool ClonJugadores { get; set; }
    public bool ClonConfiguracion { get; set; }
    public bool ClonMultas { get; set; }
    public bool ClonCanchas { get; set; }
    public string? NombreAnterior { get; set; }
    public string? NombreNuevo { get; set; }
    public string? Notas { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
}