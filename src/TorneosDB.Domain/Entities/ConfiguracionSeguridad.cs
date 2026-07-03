namespace TorneosDB.Domain.Entities;

public class ConfiguracionSeguridad
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int LongitudMinima { get; set; }
    public bool RequiereMayusculas { get; set; }
    public bool RequiereMinusculas { get; set; }
    public bool RequiereNumeros { get; set; }
    public bool RequiereCaracteresEspeciales { get; set; }
    public bool NoPermiteComunes { get; set; }
    public int ExpiracionDias { get; set; }
    public int HistorialContrasenas { get; set; }
    public int IntentosMaximos { get; set; }
    public int TiempoBloqueoMinutos { get; set; }
    public bool Fa2Obligatorio { get; set; }
    public int CaptchaDespuesIntentos { get; set; }
    public DateTime FechaActualizacion { get; set; }
    public int? IdUsuarioActualizacion { get; set; }
    public bool Activo { get; set; }
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}