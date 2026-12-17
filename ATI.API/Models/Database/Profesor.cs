using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class Profesor
{
    public int IdMaestro { get; set; }

    public string IdUes { get; set; } = null!;

    public string Nombre { get; set; } = null!;

    public int? Edad { get; set; }

    public string? Sexo { get; set; }

    public string? Especializacion { get; set; }

    public bool Activo { get; set; }

    public virtual Ue IdUesNavigation { get; set; } = null!;

    public virtual ICollection<ProfesorMaterium> ProfesorMateria { get; set; } = new List<ProfesorMaterium>();
}
