namespace TorneosDB.Domain.Entities;

public class Equipo
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? NombreCorto { get; set; }
    public string? EscudoUrl { get; set; }
    public string? ColorPrimario { get; set; }
    public string? ColorSecundario { get; set; }
    public DateTime? FechaFundacion { get; set; }
    public string? Ciudad { get; set; }
    public string? Pais { get; set; }
    public string? Email { get; set; }
    public string? Telefono { get; set; }
    public string? SitioWeb { get; set; }
    public int? IdCapitan { get; set; }
    public int IdCreador { get; set; }
    public string Estado { get; set; }
    public bool Verificado { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime FechaModificacion { get; set; }
    public bool Activo { get; set; }
    public string Metadata { get; set; }
    public virtual AnunciosDestinatario AnunciosDestinatario { get; set; }
    public virtual AsistenciasPartido AsistenciasPartido { get; set; }
    public virtual Convocatoria Convocatoria { get; set; }
    public virtual Credencial Credencial { get; set; }
    public virtual EquiposTorneo EquiposTorneo { get; set; }
    public virtual EstadisticasEquiposTorneo EstadisticasEquiposTorneo { get; set; }
    public virtual EstadisticasJugador EstadisticasJugador { get; set; }
    public virtual JugadoresEquipo JugadoresEquipo { get; set; }
    public virtual Multa Multa { get; set; }
    public virtual Notificacion Notificacion { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual PartidosEvento PartidosEvento { get; set; }
    public virtual PenalesDetalle PenalesDetalle { get; set; }
    public virtual PenalesTanda PenalesTanda { get; set; }
    public virtual Suspension Suspension { get; set; }
    public virtual UsuariosRol UsuariosRol { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}