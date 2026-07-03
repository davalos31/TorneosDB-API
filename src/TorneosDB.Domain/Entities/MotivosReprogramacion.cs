namespace TorneosDB.Domain.Entities;

public class MotivosReprogramacion
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public bool RequiereAprobacion { get; set; }
    public bool Activo { get; set; }
    public virtual PartidosReprogramacion PartidosReprogramacion { get; set; }
}