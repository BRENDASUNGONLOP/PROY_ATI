using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class Tutor
{
    public int IdTutor { get; set; }

    public string IdUes { get; set; } = null!;

    public string Nombre { get; set; } = null!;

    public int? Edad { get; set; }

    public string? Sexo { get; set; }

    public virtual Ue IdUesNavigation { get; set; } = null!;

    public virtual ICollection<TutorEstudiante> TutorEstudiantes { get; set; } = new List<TutorEstudiante>();
}
