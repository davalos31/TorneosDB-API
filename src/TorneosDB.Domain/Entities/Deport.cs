namespace TorneosDB.Domain.Entities;

public class Deport
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public int JugadoresPorEquipo { get; set; }
    public bool PermiteEmpate { get; set; }
    public int TiempoPartidoMinutos { get; set; }
    public int TiempoMedioTiempoMinutos { get; set; }
    public bool PermiteProrroga { get; set; }
    public int TiempoProrrogaMinutos { get; set; }
    public bool PermitePenales { get; set; }
    public string? IconoUrl { get; set; }
    public bool Activo { get; set; }
    public virtual PlanesAlimentacion PlanesAlimentacion { get; set; }
    public virtual RutinasEntrenamiento RutinasEntrenamiento { get; set; }
    public virtual Torneo Torneo { get; set; }
}