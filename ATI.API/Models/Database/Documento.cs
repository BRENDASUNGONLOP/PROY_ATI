using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class Documento
{
    public int IdDocumento { get; set; }

    public string IdUes { get; set; } = null!;

    public string? Tipo { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Ruta { get; set; }

    public DateTime? FechaActualizacion { get; set; }

    public string? Periodo { get; set; }

    public virtual Ue IdUesNavigation { get; set; } = null!;

    public virtual ICollection<PermisoDocumento> PermisoDocumentos { get; set; } = new List<PermisoDocumento>();
}
