using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class Estudiante
{
    public int Matricula { get; set; }

    public string IdUes { get; set; } = null!;

    public int IdCarrera { get; set; }

    public string Nombre { get; set; } = null!;

    public int? Edad { get; set; }

    public bool Estatus { get; set; }

    public bool BajaTemporal { get; set; }

    public int? SemestreActual { get; set; }

    public virtual ICollection<HistorialAcademico> HistorialAcademicos { get; set; } = new List<HistorialAcademico>();

    public virtual Carrera IdCarreraNavigation { get; set; } = null!;

    public virtual Ue IdUesNavigation { get; set; } = null!;

    public virtual ICollection<TutorEstudiante> TutorEstudiantes { get; set; } = new List<TutorEstudiante>();
}
