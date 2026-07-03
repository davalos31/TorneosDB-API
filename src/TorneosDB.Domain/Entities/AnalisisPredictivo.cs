namespace TorneosDB.Domain.Entities;

public class AnalisisPredictivo
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdJugador { get; set; }
    public int? IdTorneo { get; set; }
    public string? Proyeccion { get; set; }
    public string? AreasMejora { get; set; }
    public string? RiesgosLesion { get; set; }
    public string? MetricasAnalizadas { get; set; }
    public DateTime FechaAnalisis { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
}