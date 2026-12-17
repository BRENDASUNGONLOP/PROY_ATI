using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class ProfesorMaterium
{
    public int IdProfesorMateria { get; set; }

    public int IdMaestro { get; set; }

    public int IdMateria { get; set; }

    public string Periodo { get; set; } = null!;

    public string Grupo { get; set; } = null!;

    public virtual Profesor IdMaestroNavigation { get; set; } = null!;

    public virtual Materium IdMateriaNavigation { get; set; } = null!;
}
