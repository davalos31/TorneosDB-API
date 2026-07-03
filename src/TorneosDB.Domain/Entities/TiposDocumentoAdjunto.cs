namespace TorneosDB.Domain.Entities;

public class TiposDocumentoAdjunto
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public bool Activo { get; set; }
    public virtual DocumentosAdjunto DocumentosAdjunto { get; set; }
}