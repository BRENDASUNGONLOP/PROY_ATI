using System;
using System.Collections.Generic;

namespace ATI.API.Models.Database;

public partial class Ue
{
    public string IdUes { get; set; } = null!;

    public string Nombre { get; set; } = null!;

    public string? Ubicacion { get; set; }

    public int NumeroCarreras { get; set; }

    public int NumeroEstudiantes { get; set; }

    public virtual ICollection<Administrador> Administradors { get; set; } = new List<Administrador>();

    public virtual ICollection<Carrera> Carreras { get; set; } = new List<Carrera>();

    public virtual ICollection<Documento> Documentos { get; set; } = new List<Documento>();

    public virtual ICollection<Estudiante> Estudiantes { get; set; } = new List<Estudiante>();

    public virtual ICollection<Profesor> Profesors { get; set; } = new List<Profesor>();

    public virtual ICollection<Tutor> Tutors { get; set; } = new List<Tutor>();
}
