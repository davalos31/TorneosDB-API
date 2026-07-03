namespace TorneosDB.Domain.Entities;

public class FasesTorneoCatalogo
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public int Orden { get; set; }
    public int? EquiposRequeridos { get; set; }
    public string? Descripcion { get; set; }
    public bool Activo { get; set; }
    public virtual TorneosFas TorneosFas { get; set; }
}