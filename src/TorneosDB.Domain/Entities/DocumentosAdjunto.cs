namespace TorneosDB.Domain.Entities;

public class DocumentosAdjunto
{
    public int Id { get; set; }
    public string Codigo { get; set; }
    public string TablaOrigen { get; set; }
    public int IdOrigen { get; set; }
    public int? IdTipoDocumentoAdjunto { get; set; }
    public string NombreDocumento { get; set; }
    public string? EntidadEmisora { get; set; }
    public string? NumeroDocumentoAdjunto { get; set; }
    public DateTime? FechaEmision { get; set; }
    public string ArchivoUrl { get; set; }
    public string? ArchivoNombre { get; set; }
    public string? ArchivoTipo { get; set; }
    public long? ArchivoTamanoBytes { get; set; }
    public bool Verificado { get; set; }
    public DateTime? FechaVerificacion { get; set; }
    public int? IdUsuarioVerificador { get; set; }
    public DateTime FechaCarga { get; set; }
    public int? IdUsuarioCarga { get; set; }
    public string Metadata { get; set; }
    public virtual SolicitudesVerificacion SolicitudesVerificacion { get; set; }
    public virtual SolicitudesVerificacion SolicitudesVerificacion { get; set; }
    public virtual SolicitudesVerificacion SolicitudesVerificacion { get; set; }
    public virtual ICollection<TiposDocumentoAdjunto> TiposDocumentoAdjuntos { get; set; } = new List<TiposDocumentoAdjunto>();
    public virtual ICollection<Usuario> Usuarios { get; set; } = new List<Usuario>();
}