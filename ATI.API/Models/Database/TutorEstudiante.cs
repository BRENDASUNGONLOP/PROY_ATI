using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class TutorEstudiante
{
    public int IdTutor { get; set; }

    public int Matricula { get; set; }

    public DateOnly FechaAsignacion { get; set; }

    public bool Activo { get; set; }

    public virtual Tutor IdTutorNavigation { get; set; } = null!;

    public virtual Estudiante MatriculaNavigation { get; set; } = null!;
}
