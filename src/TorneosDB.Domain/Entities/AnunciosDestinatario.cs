namespace TorneosDB.Domain.Entities;

public class AnunciosDestinatario
{
    public int Id { get; set; }
    public int IdAnuncio { get; set; }
    public int? IdUsuario { get; set; }
    public int? IdEquipo { get; set; }
    public bool Leido { get; set; }
    public DateTime? FechaLectura { get; set; }
    public virtual ICollection<Anuncio> Anuncios { get; set; } = new List<Anuncio>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
}