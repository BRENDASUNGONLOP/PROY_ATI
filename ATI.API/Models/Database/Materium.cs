using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class Materium
{
    public int IdMateria { get; set; }

    public int IdCarrera { get; set; }

    public string Nombre { get; set; } = null!;

    public int Semestre { get; set; }

    public bool EsSeriada { get; set; }

    public int? IdMateriaPrerrequisito { get; set; }

    public virtual ICollection<HistorialAcademico> HistorialAcademicos { get; set; } = new List<HistorialAcademico>();

    public virtual Carrera IdCarreraNavigation { get; set; } = null!;

    public virtual Materium? IdMateriaPrerrequisitoNavigation { get; set; }

    public virtual ICollection<Materium> InverseIdMateriaPrerrequisitoNavigation { get; set; } = new List<Materium>();

    public virtual ICollection<ProfesorMaterium> ProfesorMateria { get; set; } = new List<ProfesorMaterium>();
}
