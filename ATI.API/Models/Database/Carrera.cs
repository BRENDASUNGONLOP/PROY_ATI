using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class Carrera
{
    public int IdCarrera { get; set; }

    public string IdUes { get; set; } = null!;

    public string Nombre { get; set; } = null!;

    public int NumeroSemestres { get; set; }

    public virtual ICollection<Estudiante> Estudiantes { get; set; } = new List<Estudiante>();

    public virtual Ue IdUesNavigation { get; set; } = null!;

    public virtual ICollection<Materium> Materia { get; set; } = new List<Materium>();
}
