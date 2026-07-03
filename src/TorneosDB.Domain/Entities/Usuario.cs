namespace TorneosDB.Domain.Entities;

public class Usuario
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdTipoUsuario { get; set; }
    public string Nombres { get; set; }
    public string Apellidos { get; set; }
    public DateTime? FechaNacimiento { get; set; }
    public string? Genero { get; set; }
    public int? IdTipoDocumento { get; set; }
    public string? NumeroDocumento { get; set; }
    public string Email { get; set; }
    public string CodigoPaisTelefono { get; set; }
    public string? Telefono { get; set; }
    public string? TelefonoEmergencia { get; set; }
    public string? Pais { get; set; }
    public string? Ciudad { get; set; }
    public string? Direccion { get; set; }
    public string PasswordHash { get; set; }
    public string Salt { get; set; }
    public string? FotoPerfilUrl { get; set; }
    public string? Biografia { get; set; }
    public bool IdentidadVerificada { get; set; }
    public DateTime? FechaVerificacionIdentidad { get; set; }
    public int? IdUsuarioVerificador { get; set; }
    public string? MotivoRechazoVerificacion { get; set; }
    public bool Fa2Activado { get; set; }
    public string? Fa2Secreto { get; set; }
    public string? Fa2CodigosRespaldo { get; set; }
    public bool EmailVerificado { get; set; }
    public bool TelefonoVerificado { get; set; }
    public string? CodigoVerificacionEmail { get; set; }
    public DateTime? FechaExpiracionVerificacionEmail { get; set; }
    public int IntentosVerificacionEmail { get; set; }
    public int IntentosFallidosLogin { get; set; }
    public DateTime? FechaUltimoIntentoFallido { get; set; }
    public bool CaptchaRequerido { get; set; }
    public bool Bloqueado { get; set; }
    public DateTime? FechaBloqueo { get; set; }
    public string? MotivoBloqueo { get; set; }
    public bool TerminosAceptados { get; set; }
    public DateTime? FechaAceptacionTerminos { get; set; }
    public string? IpRegistro { get; set; }
    public string? UserAgentRegistro { get; set; }
    public string? UbicacionRegistro { get; set; }
    public bool Activo { get; set; }
    public DateTime? FechaUltimaConexion { get; set; }
    public DateTime FechaRegistro { get; set; }
    public DateTime FechaModificacion { get; set; }
    public string Metadata { get; set; }
    public virtual ActasFirma ActasFirma { get; set; }
    public virtual ActasPartido ActasPartido { get; set; }
    public virtual AnalisisPredictivo AnalisisPredictivo { get; set; }
    public virtual Anuncio Anuncio { get; set; }
    public virtual AnunciosDestinatario AnunciosDestinatario { get; set; }
    public virtual AsistenciasPartido AsistenciasPartido { get; set; }
    public virtual AuditoriaAccion AuditoriaAccion { get; set; }
    public virtual BloqueosCancha BloqueosCancha { get; set; }
    public virtual Cancha Cancha { get; set; }
    public virtual ConfiguracionPrivacidad ConfiguracionPrivacidad { get; set; }
    public virtual ConfiguracionSeguridad ConfiguracionSeguridad { get; set; }
    public virtual Convocatoria Convocatoria { get; set; }
    public virtual Credencial Credencial { get; set; }
    public virtual Credencial Credencial { get; set; }
    public virtual DispositivosUsuario DispositivosUsuario { get; set; }
    public virtual DocumentosAdjunto DocumentosAdjunto { get; set; }
    public virtual DocumentosAdjunto DocumentosAdjunto { get; set; }
    public virtual Equipo Equipo { get; set; }
    public virtual Equipo Equipo { get; set; }
    public virtual EquiposTorneo EquiposTorneo { get; set; }
    public virtual EstadisticasJugador EstadisticasJugador { get; set; }
    public virtual HistorialContrasena HistorialContrasena { get; set; }
    public virtual JugadoresEquipo JugadoresEquipo { get; set; }
    public virtual Multa Multa { get; set; }
    public virtual Multa Multa { get; set; }
    public virtual MultasHistorialPago MultasHistorialPago { get; set; }
    public virtual MultasHistorialPago MultasHistorialPago { get; set; }
    public virtual Notificacion Notificacion { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual PartidosEvento PartidosEvento { get; set; }
    public virtual PartidosEvento PartidosEvento { get; set; }
    public virtual PartidosEvento PartidosEvento { get; set; }
    public virtual PartidosEvento PartidosEvento { get; set; }
    public virtual PartidosEvento PartidosEvento { get; set; }
    public virtual PartidosReprogramacion PartidosReprogramacion { get; set; }
    public virtual PartidosReprogramacion PartidosReprogramacion { get; set; }
    public virtual PenalesDetalle PenalesDetalle { get; set; }
    public virtual PlanesAlimentacion PlanesAlimentacion { get; set; }
    public virtual PlantillasEmail PlantillasEmail { get; set; }
    public virtual PreferenciasNotificacion PreferenciasNotificacion { get; set; }
    public virtual RecuperacionesContrasena RecuperacionesContrasena { get; set; }
    public virtual ReglasSuspension ReglasSuspension { get; set; }
    public virtual RolesPermiso RolesPermiso { get; set; }
    public virtual RutinasEntrenamiento RutinasEntrenamiento { get; set; }
    public virtual SolicitudesArbitro SolicitudesArbitro { get; set; }
    public virtual SolicitudesArbitro SolicitudesArbitro { get; set; }
    public virtual SolicitudesVerificacion SolicitudesVerificacion { get; set; }
    public virtual SolicitudesVerificacion SolicitudesVerificacion { get; set; }
    public virtual Suspension Suspension { get; set; }
    public virtual Suspension Suspension { get; set; }
    public virtual Torneo Torneo { get; set; }
    public virtual Torneo Torneo { get; set; }
    public virtual Torneo Torneo { get; set; }
    public virtual TorneosArbitrosConfig TorneosArbitrosConfig { get; set; }
    public virtual TorneosArbitrosConfig TorneosArbitrosConfig { get; set; }
    public virtual TorneosCancha TorneosCancha { get; set; }
    public virtual TorneosCategoria TorneosCategoria { get; set; }
    public virtual TorneosFechasBloqueada TorneosFechasBloqueada { get; set; }
    public virtual TorneosHistorialClonacion TorneosHistorialClonacion { get; set; }
    public virtual TorneosHorario TorneosHorario { get; set; }
    public virtual TorneosReglamento TorneosReglamento { get; set; }
    public virtual TorneosSorteo TorneosSorteo { get; set; }
    public virtual Usuario Usuario { get; set; }
    public virtual UsuariosRol UsuariosRol { get; set; }
    public virtual UsuariosRol UsuariosRol { get; set; }
    public virtual WoDocumentosSoporte WoDocumentosSoporte { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<TiposUsuario> TiposUsuarios { get; set; } = new List<TiposUsuario>();
    public virtual ICollection<TiposDocumento> TiposDocumentos { get; set; } = new List<TiposDocumento>();
}