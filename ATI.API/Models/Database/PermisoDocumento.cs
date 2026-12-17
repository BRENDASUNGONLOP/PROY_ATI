using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class PermisoDocumento
{
    public int IdPermiso { get; set; }

    public int IdDocumento { get; set; }

    public string Rol { get; set; } = null!;

    public bool PuedeConsultar { get; set; }

    public virtual Documento IdDocumentoNavigation { get; set; } = null!;
}
