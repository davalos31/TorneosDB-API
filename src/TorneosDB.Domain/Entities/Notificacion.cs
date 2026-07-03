namespace TorneosDB.Domain.Entities;

public class Notificacion
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTipoNotificacion { get; set; }
    public int IdUsuarioDestino { get; set; }
    public string Titulo { get; set; }
    public string Mensaje { get; set; }
    public string Prioridad { get; set; }
    public int? IdTorneo { get; set; }
    public int? IdEquipo { get; set; }
    public int? IdPartido { get; set; }
    public int? IdMulta { get; set; }
    public int? IdAnuncio { get; set; }
    public string? AccionUrl { get; set; }
    public string? AccionTipo { get; set; }
    public bool Leida { get; set; }
    public DateTime? FechaLectura { get; set; }
    public bool Archivada { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime? FechaProgramadaEnvio { get; set; }
    public bool Enviada { get; set; }
    public DateTime? FechaEnvio { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<Partido> Partidos { get; set; } = new List<Partido>();
    public virtual ICollection<Multa> Multas { get; set; } = new List<Multa>();
    public virtual ICollection<Anuncio> Anuncios { get; set; } = new List<Anuncio>();
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<TiposNotificacion> TiposNotificacions { get; set; } = new List<TiposNotificacion>();
}