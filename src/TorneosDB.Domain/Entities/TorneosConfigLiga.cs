namespace TorneosDB.Domain.Entities;

public class TorneosConfigLiga
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public bool IdaYVuelta { get; set; }
    public int PuntosVictoria { get; set; }
    public int PuntosEmpate { get; set; }
    public int PuntosDerrota { get; set; }
    public int PuntosWoGanador { get; set; }
    public int PuntosWoPerdedor { get; set; }
    public string CriterioDesempate1 { get; set; }
    public string? CriterioDesempate2 { get; set; }
    public string? CriterioDesempate3 { get; set; }
    public string? CriterioDesempate4 { get; set; }
    public bool AplicaPenalesEmpate { get; set; }
    public int? JornadasTotales { get; set; }
    public int DescansosPorEquipo { get; set; }
    public DateTime FechaCreacion { get; set; }
    public bool Activo { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
}