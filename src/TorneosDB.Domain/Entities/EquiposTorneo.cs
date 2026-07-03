namespace TorneosDB.Domain.Entities;

public class EquiposTorneo
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdEquipo { get; set; }
    public int IdTorneo { get; set; }
    public int? IdCategoria { get; set; }
    public DateTime FechaInscripcion { get; set; }
    public bool Aprobado { get; set; }
    public DateTime? FechaAprobacion { get; set; }
    public int? IdUsuarioAprobacion { get; set; }
    public string? MotivoRechazo { get; set; }
    public string? DetalleValidaciones { get; set; }
    public string? LetraGrupo { get; set; }
    public bool TieneBye { get; set; }
    public int? IdFaseBye { get; set; }
    public string Estado { get; set; }
    public string? MotivoEstado { get; set; }
    public string Metadata { get; set; }
    public bool Activo { get; set; }
    public virtual ICollection<Equipo> Equipos { get; set; } = new List<Equipo>();
    public virtual ICollection<Torneo> Torneos { get; set; } = new List<Torneo>();
    public virtual ICollection<TorneosCategoria> TorneosCategorias { get; set; } = new List<TorneosCategoria>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
    public virtual ICollection<TorneosFas> TorneosFass { get; set; } = new List<TorneosFas>();
}