namespace TorneosDB.Domain.Entities;

public class TiposMulta
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public string? Categoria { get; set; }
    public bool Activo { get; set; }
    public virtual Multa Multa { get; set; }
    public virtual TorneosConfigMulta TorneosConfigMulta { get; set; }
}