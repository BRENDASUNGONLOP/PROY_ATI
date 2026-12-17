using System;
using System.Collections.Generic;
using ATI.API.Models.Database;
using Microsoft.EntityFrameworkCore;

namespace ATI.API.Data.Scaffolded;

public partial class AtiDatabaseContext : DbContext
{
    public AtiDatabaseContext(DbContextOptions<AtiDatabaseContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Administrador> Administradors { get; set; }

    public virtual DbSet<Carrera> Carreras { get; set; }

    public virtual DbSet<Documento> Documentos { get; set; }

    public virtual DbSet<Estudiante> Estudiantes { get; set; }

    public virtual DbSet<HistorialAcademico> HistorialAcademicos { get; set; }

    public virtual DbSet<Materium> Materia { get; set; }

    public virtual DbSet<PermisoDocumento> PermisoDocumentos { get; set; }

    public virtual DbSet<Profesor> Profesors { get; set; }

    public virtual DbSet<ProfesorMaterium> ProfesorMateria { get; set; }

    public virtual DbSet<Tutor> Tutors { get; set; }

    public virtual DbSet<TutorEstudiante> TutorEstudiantes { get; set; }

    public virtual DbSet<Ue> Ues { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.HasPostgresExtension("vector");

        modelBuilder.Entity<Administrador>(entity =>
        {
            entity.HasKey(e => e.IdCoordinador).HasName("pk_administrador");

            entity.ToTable("administrador");

            entity.Property(e => e.IdCoordinador)
                .ValueGeneratedNever()
                .HasColumnName("id_coordinador");
            entity.Property(e => e.Edad).HasColumnName("edad");
            entity.Property(e => e.IdUes)
                .HasMaxLength(30)
                .HasColumnName("id_ues");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .HasColumnName("nombre");
            entity.Property(e => e.Sexo)
                .HasMaxLength(20)
                .HasColumnName("sexo");

            entity.HasOne(d => d.IdUesNavigation).WithMany(p => p.Administradors)
                .HasForeignKey(d => d.IdUes)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_administrador_ues");
        });

        modelBuilder.Entity<Carrera>(entity =>
        {
            entity.HasKey(e => e.IdCarrera).HasName("pk_carrera");

            entity.ToTable("carrera");

            entity.Property(e => e.IdCarrera)
                .ValueGeneratedNever()
                .HasColumnName("id_carrera");
            entity.Property(e => e.IdUes)
                .HasMaxLength(30)
                .HasColumnName("id_ues");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .HasColumnName("nombre");
            entity.Property(e => e.NumeroSemestres).HasColumnName("numero_semestres");

            entity.HasOne(d => d.IdUesNavigation).WithMany(p => p.Carreras)
                .HasForeignKey(d => d.IdUes)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_carrera_ues");
        });

        modelBuilder.Entity<Documento>(entity =>
        {
            entity.HasKey(e => e.IdDocumento).HasName("pk_documento");

            entity.ToTable("documento");

            entity.Property(e => e.IdDocumento)
                .ValueGeneratedNever()
                .HasColumnName("id_documento");
            entity.Property(e => e.FechaActualizacion)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_actualizacion");
            entity.Property(e => e.IdUes)
                .HasMaxLength(30)
                .HasColumnName("id_ues");
            entity.Property(e => e.Nombre)
                .HasMaxLength(150)
                .HasColumnName("nombre");
            entity.Property(e => e.Periodo)
                .HasMaxLength(30)
                .HasColumnName("periodo");
            entity.Property(e => e.Ruta)
                .HasMaxLength(255)
                .HasColumnName("ruta");
            entity.Property(e => e.Tipo)
                .HasMaxLength(50)
                .HasColumnName("tipo");

            entity.HasOne(d => d.IdUesNavigation).WithMany(p => p.Documentos)
                .HasForeignKey(d => d.IdUes)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_documento_ues");
        });

        modelBuilder.Entity<Estudiante>(entity =>
        {
            entity.HasKey(e => e.Matricula).HasName("pk_estudiante");

            entity.ToTable("estudiante");

            entity.Property(e => e.Matricula)
                .ValueGeneratedNever()
                .HasColumnName("matricula");
            entity.Property(e => e.BajaTemporal).HasColumnName("baja_temporal");
            entity.Property(e => e.Edad).HasColumnName("edad");
            entity.Property(e => e.Estatus).HasColumnName("estatus");
            entity.Property(e => e.IdCarrera).HasColumnName("id_carrera");
            entity.Property(e => e.IdUes)
                .HasMaxLength(30)
                .HasColumnName("id_ues");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .HasColumnName("nombre");
            entity.Property(e => e.SemestreActual).HasColumnName("semestre_actual");

            entity.HasOne(d => d.IdCarreraNavigation).WithMany(p => p.Estudiantes)
                .HasForeignKey(d => d.IdCarrera)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_estudiante_carrera");

            entity.HasOne(d => d.IdUesNavigation).WithMany(p => p.Estudiantes)
                .HasForeignKey(d => d.IdUes)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_estudiante_ues");
        });

        modelBuilder.Entity<HistorialAcademico>(entity =>
        {
            entity.HasKey(e => e.IdHistorial).HasName("pk_historial_academico");

            entity.ToTable("historial_academico");

            entity.Property(e => e.IdHistorial)
                .ValueGeneratedNever()
                .HasColumnName("id_historial");
            entity.Property(e => e.Calificacion)
                .HasPrecision(5, 2)
                .HasColumnName("calificacion");
            entity.Property(e => e.Creditos).HasColumnName("creditos");
            entity.Property(e => e.Estado)
                .HasMaxLength(30)
                .HasColumnName("estado");
            entity.Property(e => e.IdMateria).HasColumnName("id_materia");
            entity.Property(e => e.Matricula).HasColumnName("matricula");
            entity.Property(e => e.SemestreCursado).HasColumnName("semestre_cursado");

            entity.HasOne(d => d.IdMateriaNavigation).WithMany(p => p.HistorialAcademicos)
                .HasForeignKey(d => d.IdMateria)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_historial_materia");

            entity.HasOne(d => d.MatriculaNavigation).WithMany(p => p.HistorialAcademicos)
                .HasForeignKey(d => d.Matricula)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_historial_estudiante");
        });

        modelBuilder.Entity<Materium>(entity =>
        {
            entity.HasKey(e => e.IdMateria).HasName("pk_materia");

            entity.ToTable("materia");

            entity.Property(e => e.IdMateria)
                .ValueGeneratedNever()
                .HasColumnName("id_materia");
            entity.Property(e => e.EsSeriada).HasColumnName("es_seriada");
            entity.Property(e => e.IdCarrera).HasColumnName("id_carrera");
            entity.Property(e => e.IdMateriaPrerrequisito).HasColumnName("id_materia_prerrequisito");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .HasColumnName("nombre");
            entity.Property(e => e.Semestre).HasColumnName("semestre");

            entity.HasOne(d => d.IdCarreraNavigation).WithMany(p => p.Materia)
                .HasForeignKey(d => d.IdCarrera)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_materia_carrera");

            entity.HasOne(d => d.IdMateriaPrerrequisitoNavigation).WithMany(p => p.InverseIdMateriaPrerrequisitoNavigation)
                .HasForeignKey(d => d.IdMateriaPrerrequisito)
                .HasConstraintName("fk_materia_prerrequisito");
        });

        modelBuilder.Entity<PermisoDocumento>(entity =>
        {
            entity.HasKey(e => e.IdPermiso).HasName("pk_permiso_documento");

            entity.ToTable("permiso_documento");

            entity.Property(e => e.IdPermiso)
                .ValueGeneratedNever()
                .HasColumnName("id_permiso");
            entity.Property(e => e.IdDocumento).HasColumnName("id_documento");
            entity.Property(e => e.PuedeConsultar).HasColumnName("puede_consultar");
            entity.Property(e => e.Rol)
                .HasMaxLength(30)
                .HasColumnName("rol");

            entity.HasOne(d => d.IdDocumentoNavigation).WithMany(p => p.PermisoDocumentos)
                .HasForeignKey(d => d.IdDocumento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_permiso_documento_documento");
        });

        modelBuilder.Entity<Profesor>(entity =>
        {
            entity.HasKey(e => e.IdMaestro).HasName("pk_profesor");

            entity.ToTable("profesor");

            entity.Property(e => e.IdMaestro)
                .ValueGeneratedNever()
                .HasColumnName("id_maestro");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.Edad).HasColumnName("edad");
            entity.Property(e => e.Especializacion)
                .HasMaxLength(100)
                .HasColumnName("especializacion");
            entity.Property(e => e.IdUes)
                .HasMaxLength(30)
                .HasColumnName("id_ues");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .HasColumnName("nombre");
            entity.Property(e => e.Sexo)
                .HasMaxLength(20)
                .HasColumnName("sexo");

            entity.HasOne(d => d.IdUesNavigation).WithMany(p => p.Profesors)
                .HasForeignKey(d => d.IdUes)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_profesor_ues");
        });

        modelBuilder.Entity<ProfesorMaterium>(entity =>
        {
            entity.HasKey(e => e.IdProfesorMateria).HasName("pk_profesor_materia");

            entity.ToTable("profesor_materia");

            entity.Property(e => e.IdProfesorMateria)
                .ValueGeneratedNever()
                .HasColumnName("id_profesor_materia");
            entity.Property(e => e.Grupo)
                .HasMaxLength(20)
                .HasColumnName("grupo");
            entity.Property(e => e.IdMaestro).HasColumnName("id_maestro");
            entity.Property(e => e.IdMateria).HasColumnName("id_materia");
            entity.Property(e => e.Periodo)
                .HasMaxLength(30)
                .HasColumnName("periodo");

            entity.HasOne(d => d.IdMaestroNavigation).WithMany(p => p.ProfesorMateria)
                .HasForeignKey(d => d.IdMaestro)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_profesor_materia_profesor");

            entity.HasOne(d => d.IdMateriaNavigation).WithMany(p => p.ProfesorMateria)
                .HasForeignKey(d => d.IdMateria)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_profesor_materia_materia");
        });

        modelBuilder.Entity<Tutor>(entity =>
        {
            entity.HasKey(e => e.IdTutor).HasName("pk_tutor");

            entity.ToTable("tutor");

            entity.Property(e => e.IdTutor)
                .ValueGeneratedNever()
                .HasColumnName("id_tutor");
            entity.Property(e => e.Edad).HasColumnName("edad");
            entity.Property(e => e.IdUes)
                .HasMaxLength(30)
                .HasColumnName("id_ues");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .HasColumnName("nombre");
            entity.Property(e => e.Sexo)
                .HasMaxLength(20)
                .HasColumnName("sexo");

            entity.HasOne(d => d.IdUesNavigation).WithMany(p => p.Tutors)
                .HasForeignKey(d => d.IdUes)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_tutor_ues");
        });

        modelBuilder.Entity<TutorEstudiante>(entity =>
        {
            entity.HasKey(e => new { e.IdTutor, e.Matricula }).HasName("pk_tutor_estudiante");

            entity.ToTable("tutor_estudiante");

            entity.Property(e => e.IdTutor).HasColumnName("id_tutor");
            entity.Property(e => e.Matricula).HasColumnName("matricula");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.FechaAsignacion).HasColumnName("fecha_asignacion");

            entity.HasOne(d => d.IdTutorNavigation).WithMany(p => p.TutorEstudiantes)
                .HasForeignKey(d => d.IdTutor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_tutor_estudiante_tutor");

            entity.HasOne(d => d.MatriculaNavigation).WithMany(p => p.TutorEstudiantes)
                .HasForeignKey(d => d.Matricula)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_tutor_estudiante_estudiante");
        });

        modelBuilder.Entity<Ue>(entity =>
        {
            entity.HasKey(e => e.IdUes).HasName("pk_ues");

            entity.ToTable("ues");

            entity.Property(e => e.IdUes)
                .HasMaxLength(30)
                .HasColumnName("id_ues");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .HasColumnName("nombre");
            entity.Property(e => e.NumeroCarreras).HasColumnName("numero_carreras");
            entity.Property(e => e.NumeroEstudiantes).HasColumnName("numero_estudiantes");
            entity.Property(e => e.Ubicacion)
                .HasMaxLength(100)
                .HasColumnName("ubicacion");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
