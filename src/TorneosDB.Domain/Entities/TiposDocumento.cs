namespace TorneosDB.Domain.Entities;

public class TiposDocumento
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public string? PatronValidacion { get; set; }
    public bool Activo { get; set; }
    public virtual Usuario Usuario { get; set; }
}