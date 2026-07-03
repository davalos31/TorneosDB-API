namespace TorneosDB.Domain.Entities;

public class Torneo
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string Nombre { get; set; }
    public string? Descripcion { get; set; }
    public int IdDeporte { get; set; }
    public int IdFormato { get; set; }
    public DateTime FechaInicio { get; set; }
    public DateTime? FechaFin { get; set; }
    public DateTime? FechaLimiteInscripcion { get; set; }
    public string? Ubicacion { get; set; }
    public string? Ciudad { get; set; }
    public string? Pais { get; set; }
    public decimal? Latitud { get; set; }
    public decimal? Longitud { get; set; }
    public int EquiposMinimos { get; set; }
    public int? EquiposMaximos { get; set; }
    public bool PermiteEquiposImpares { get; set; }
    public int? EdadMinima { get; set; }
    public int? EdadMaxima { get; set; }
    public string? GeneroPermitido { get; set; }
    public int? DuracionPartido { get; set; }
    public int? TiempoMedioTiempo { get; set; }
    public bool PermiteProrroga { get; set; }
    public int? TiempoProrroga { get; set; }
    public bool PermitePenales { get; set; }
    public int? NumSustituciones { get; set; }
    public int? JugadoresCancha { get; set; }
    public string Estado { get; set; }
    public string? FaseActual { get; set; }
    public bool FixturePublicado { get; set; }
    public DateTime? FechaPublicacionFixture { get; set; }
    public int? IdUsuarioPublicaFixture { get; set; }
    public bool EsPublico { get; set; }
    public bool RequiereAprobacionEquipos { get; set; }
    public int IdOrganizador { get; set; }
    public string? LogoUrl { get; set; }
    public string? BannerUrl { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime FechaModificacion { get; set; }
    public int? IdUsuarioModificacion { get; set; }
    public bool Activo { get; set; }
    public string Metadata { get; set; }
    public virtual AnalisisPredictivo AnalisisPredictivo { get; set; }
    public virtual Anuncio Anuncio { get; set; }
    public virtual Credencial Credencial { get; set; }
    public virtual EquiposTorneo EquiposTorneo { get; set; }
    public virtual EstadisticasEquiposTorneo EstadisticasEquiposTorneo { get; set; }
    public virtual EstadisticasJugador EstadisticasJugador { get; set; }
    public virtual Multa Multa { get; set; }
    public virtual Notificacion Notificacion { get; set; }
    public virtual Partido Partido { get; set; }
    public virtual ReglasSuspension ReglasSuspension { get; set; }
    public virtual Suspension Suspension { get; set; }
    public virtual TorneosArbitrosConfig TorneosArbitrosConfig { get; set; }
    public virtual TorneosCancha TorneosCancha { get; set; }
    public virtual TorneosCategoria TorneosCategoria { get; set; }
    public virtual TorneosConfigCrucesGrupo TorneosConfigCrucesGrupo { get; set; }
    public virtual TorneosConfigEliminatoria TorneosConfigEliminatoria { get; set; }
    public virtual TorneosConfigGruposEliminatoria TorneosConfigGruposEliminatoria { get; set; }
    public virtual TorneosConfigLiga TorneosConfigLiga { get; set; }
    public virtual TorneosConfigMulta TorneosConfigMulta { get; set; }
    public virtual TorneosFas TorneosFas { get; set; }
    public virtual TorneosFechasBloqueada TorneosFechasBloqueada { get; set; }
    public virtual TorneosHistorialClonacion TorneosHistorialClonacion { get; set; }
    public virtual TorneosHistorialClonacion TorneosHistorialClonacion { get; set; }
    public virtual TorneosHorario TorneosHorario { get; set; }
    public virtual TorneosReglamento TorneosReglamento { get; set; }
    public virtual TorneosSorteo TorneosSorteo { get; set; }
    public virtual UsuariosRol UsuariosRol { get; set; }
    public virtual ICollection<Deport> Deports { get; set; } = new List<Deport>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<TiposFormatoTorneo> TiposFormatoTorneos { get; set; } = new List<TiposFormatoTorneo>();
}