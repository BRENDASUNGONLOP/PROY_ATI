using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class Administrador
{
    public int IdCoordinador { get; set; }

    public string IdUes { get; set; } = null!;

    public string Nombre { get; set; } = null!;

    public int? Edad { get; set; }

    public string? Sexo { get; set; }

    public virtual Ue IdUesNavigation { get; set; } = null!;
}
