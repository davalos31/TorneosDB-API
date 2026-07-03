namespace TorneosDB.Domain.Entities;

public class Anuncio
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int? IdTorneo { get; set; }
    public int IdAutor { get; set; }
    public string Titulo { get; set; }
    public string Mensaje { get; set; }
    public string Prioridad { get; set; }
    public string Audiencia { get; set; }
    public string? AdjuntosUrl { get; set; }
    public DateTime? ProgramadoPara { get; set; }
    public string Estado { get; set; }
    public DateTime? FechaEnvioReal { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime FechaModificacion { get; set; }
    public string Metadata { get; set; }
    public virtual AnunciosDestinatario AnunciosDestinatario { get; set; }
    public virtual Notificacion Notificacion { get; set; }
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}