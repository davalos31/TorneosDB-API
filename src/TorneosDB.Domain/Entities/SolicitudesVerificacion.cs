namespace TorneosDB.Domain.Entities;

public class SolicitudesVerificacion
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public int IdUsuario { get; set; }
    public int? IdDocumentoFrente { get; set; }
    public int? IdDocumentoDorso { get; set; }
    public int? IdSelfie { get; set; }
    public string? NumeroDocumentoVisible { get; set; }
    public bool DeclaraAutenticidad { get; set; }
    public DateTime? FechaDeclaracion { get; set; }
    public string Estado { get; set; }
    public DateTime? FechaRevision { get; set; }
    public int? IdUsuarioRevisor { get; set; }
    public string? MotivoRechazo { get; set; }
    public string? ComentariosRevision { get; set; }
    public DateTime FechaSolicitud { get; set; }
    public DateTime FechaModificacion { get; set; }
    public string Metadata { get; set; }
    public virtual ICollection<DocumentosAdjunto> DocumentosAdjuntos { get; set; } = new List<DocumentosAdjunto>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}