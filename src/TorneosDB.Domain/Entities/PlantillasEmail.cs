namespace TorneosDB.Domain.Entities;

public class PlantillasEmail
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string Tipo { get; set; }
    public string Asunto { get; set; }
    public string CuerpoHtml { get; set; }
    public string? VariablesDisponibles { get; set; }
    public bool Activo { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime FechaModificacion { get; set; }
    public int? IdUsuarioModificacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}