namespace TorneosDB.Domain.Entities;

public class TiposFormatoTorneo
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public bool Activo { get; set; }
    public virtual Torneo Torneo { get; set; }
    public virtual TorneosCategoria TorneosCategoria { get; set; }
}