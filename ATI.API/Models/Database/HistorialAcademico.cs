using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class HistorialAcademico
{
    public int IdHistorial { get; set; }

    public int Matricula { get; set; }

    public int IdMateria { get; set; }

    public int SemestreCursado { get; set; }

    public decimal? Calificacion { get; set; }

    public string? Estado { get; set; }

    public int? Creditos { get; set; }

    public virtual Materium IdMateriaNavigation { get; set; } = null!;

    public virtual Estudiante MatriculaNavigation { get; set; } = null!;
}
