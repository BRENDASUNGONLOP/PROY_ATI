
using ATI.API.Models;
using ATI.API.Models.Audit;
using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore;

namespace ATI.API.Data;

public class ApplicationDbContext
    : IdentityDbContext<ApplicationUser>
{
    public ApplicationDbContext(
        DbContextOptions<ApplicationDbContext> options)
        : base(options)
    {
    }

    public DbSet<UserAuditLog> UserAuditLogs { get; set; }

    protected override void OnModelCreating(ModelBuilder builder)
    {
        base.OnModelCreating(builder);

        builder.Entity<ApplicationUser>(entity =>
        {
            entity.Property(u => u.Name)
                .HasMaxLength(150)
                .IsRequired();

            entity.Property(u => u.CreatedByUserId)
                .HasMaxLength(450);

            entity.HasIndex(u => u.IdTutor)
                .IsUnique();

            entity.HasIndex(u => u.IdMaestro)
                .IsUnique();
        });

        builder.Entity<UserAuditLog>(entity =>
        {
            entity.HasKey(a => a.Id);

            entity.Property(a => a.Action)
                .HasMaxLength(50)
                .IsRequired();

            entity.Property(a => a.Description)
                .HasMaxLength(500);

            entity.Property(a => a.PerformedByUserId)
                .HasMaxLength(450);

            entity.Property(a => a.TargetUserId)
                .HasMaxLength(450);

            entity.HasIndex(a => a.CreatedAt);
        });
    }
}
