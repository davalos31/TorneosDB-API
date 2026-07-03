namespace TorneosDB.Domain.Entities;

public class TorneosConfigEliminatoria
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTorneo { get; set; }
    public bool IdaYVuelta { get; set; }
    public bool AplicaGolVisitante { get; set; }
    public bool AplicaPenalesEmpate { get; set; }
    public bool AplicaMuerteSubita { get; set; }
    public bool TieneDieciseisavos { get; set; }
    public bool TieneOctavos { get; set; }
    public bool TieneCuartos { get; set; }
    public bool TieneSemifinales { get; set; }
    public bool TieneTercerLugar { get; set; }
    public bool TieneFinal { get; set; }
    public string SistemaBye { get; set; }
    public DateTime FechaCreacion { get; set; }
    public bool Activo { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
}