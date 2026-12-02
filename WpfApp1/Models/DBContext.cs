using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace WpfApp1.Models;

public partial class DBContext : DbContext
{
    public DBContext()
    {
    }

    public DBContext(DbContextOptions<DBContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Category> Categories { get; set; }

    public virtual DbSet<Composition> Compositions { get; set; }

    public virtual DbSet<Order> Orders { get; set; }

    public virtual DbSet<Product> Products { get; set; }

    public virtual DbSet<Production> Productions { get; set; }

    public virtual DbSet<Role> Roles { get; set; }

    public virtual DbSet<Size> Sizes { get; set; }

    public virtual DbSet<StockItem> StockItems { get; set; }

    public virtual DbSet<Subcategory> Subcategories { get; set; }

    public virtual DbSet<User> Users { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseNpgsql("Host=localhost;Port=5432;Database=shoes;Username=postgres;Password=postgres");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Category>(entity =>
        {
            entity.HasKey(e => e.IdCategory).HasName("category_pkey");

            entity.ToTable("category");

            entity.Property(e => e.IdCategory).HasColumnName("id_category");
            entity.Property(e => e.Category1)
                .HasMaxLength(50)
                .HasColumnName("category");
        });

        modelBuilder.Entity<Composition>(entity =>
        {
            entity.HasKey(e => e.IdComposition).HasName("composition_pkey");

            entity.ToTable("composition");

            entity.Property(e => e.IdComposition).HasColumnName("id_composition");
            entity.Property(e => e.Composition1)
                .HasMaxLength(600)
                .HasColumnName("composition");
        });

        modelBuilder.Entity<Order>(entity =>
        {
            entity.HasKey(e => e.IdOrder).HasName("order_pkey");

            entity.ToTable("order");

            entity.Property(e => e.IdOrder).HasColumnName("id_order");
            entity.Property(e => e.DataOrder)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("data_order");
            entity.Property(e => e.IdCategory).HasColumnName("id_category");
            entity.Property(e => e.IdProduction).HasColumnName("id_production");
            entity.Property(e => e.IdSize).HasColumnName("id_size");
            entity.Property(e => e.IdUser).HasColumnName("id_user");
            entity.Property(e => e.NumberOrder).HasColumnName("number_order");
            entity.Property(e => e.Price)
                .HasPrecision(10, 2)
                .HasColumnName("price");
            entity.Property(e => e.ProductName)
                .HasMaxLength(500)
                .HasColumnName("product_name");
            entity.Property(e => e.Quantity).HasColumnName("quantity");

            entity.HasOne(d => d.IdCategoryNavigation).WithMany(p => p.Orders)
                .HasForeignKey(d => d.IdCategory)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("order_id_category_fkey");

            entity.HasOne(d => d.IdProductionNavigation).WithMany(p => p.Orders)
                .HasForeignKey(d => d.IdProduction)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("order_id_production_fkey");

            entity.HasOne(d => d.IdSizeNavigation).WithMany(p => p.Orders)
                .HasForeignKey(d => d.IdSize)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("order_id_size_fkey");

            entity.HasOne(d => d.IdUserNavigation).WithMany(p => p.Orders)
                .HasForeignKey(d => d.IdUser)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("order_id_user_fkey");
        });

        modelBuilder.Entity<Product>(entity =>
        {
            entity.HasKey(e => e.IdProduct).HasName("product_pkey");

            entity.ToTable("product");

            entity.Property(e => e.IdProduct).HasColumnName("id_product");
            entity.Property(e => e.Composition)
                .HasMaxLength(700)
                .HasColumnName("composition");
            entity.Property(e => e.Description)
                .HasMaxLength(700)
                .HasColumnName("description");
            entity.Property(e => e.IdCategory).HasColumnName("id_category");
            entity.Property(e => e.IdProduction).HasColumnName("id_production");
            entity.Property(e => e.IdSubcategory).HasColumnName("id_subcategory");
            entity.Property(e => e.Img)
                .HasMaxLength(800)
                .HasColumnName("img");
            entity.Property(e => e.Price)
                .HasPrecision(10, 2)
                .HasColumnName("price");
            entity.Property(e => e.ProductName)
                .HasMaxLength(500)
                .HasColumnName("product_name");

            entity.HasOne(d => d.IdCategoryNavigation).WithMany(p => p.Products)
                .HasForeignKey(d => d.IdCategory)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("product_id_category_fkey");

            entity.HasOne(d => d.IdProductionNavigation).WithMany(p => p.Products)
                .HasForeignKey(d => d.IdProduction)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("product_id_production_fkey");

            entity.HasOne(d => d.IdSubcategoryNavigation).WithMany(p => p.Products)
                .HasForeignKey(d => d.IdSubcategory)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("product_id_subcategory_fkey");
        });

        modelBuilder.Entity<Production>(entity =>
        {
            entity.HasKey(e => e.IdProduction).HasName("production_pkey");

            entity.ToTable("production");

            entity.Property(e => e.IdProduction).HasColumnName("id_production");
            entity.Property(e => e.Production1)
                .HasMaxLength(150)
                .HasColumnName("production");
        });

        modelBuilder.Entity<Role>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("role_pkey");

            entity.ToTable("role");

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Role1)
                .HasMaxLength(150)
                .HasColumnName("role");
        });

        modelBuilder.Entity<Size>(entity =>
        {
            entity.HasKey(e => e.IdSize).HasName("size_pkey");

            entity.ToTable("size");

            entity.Property(e => e.IdSize).HasColumnName("id_size");
            entity.Property(e => e.Size1)
                .HasPrecision(4, 2)
                .HasColumnName("size");
        });

        modelBuilder.Entity<StockItem>(entity =>
        {
            entity.HasKey(e => e.IdStockItem).HasName("stock_item_pkey");

            entity.ToTable("stock_item");

            entity.Property(e => e.IdStockItem).HasColumnName("id_stock_item");
            entity.Property(e => e.IdProduction).HasColumnName("id_production");
            entity.Property(e => e.IdSize).HasColumnName("id_size");
            entity.Property(e => e.ProductName)
                .HasMaxLength(600)
                .HasColumnName("product_name");
            entity.Property(e => e.QuantityForOrder).HasColumnName("quantity_for_order");

            entity.HasOne(d => d.IdProductionNavigation).WithMany(p => p.StockItems)
                .HasForeignKey(d => d.IdProduction)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("stock_item_id_production_fkey");

            entity.HasOne(d => d.IdSizeNavigation).WithMany(p => p.StockItems)
                .HasForeignKey(d => d.IdSize)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("stock_item_id_size_fkey");
        });

        modelBuilder.Entity<Subcategory>(entity =>
        {
            entity.HasKey(e => e.IdSubcategory).HasName("subcategory_pkey");

            entity.ToTable("subcategory");

            entity.Property(e => e.IdSubcategory).HasColumnName("id_subcategory");
            entity.Property(e => e.Subcategory1)
                .HasMaxLength(100)
                .HasColumnName("subcategory");
        });

        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(e => e.IdUser).HasName("user_pkey");

            entity.ToTable("user");

            entity.Property(e => e.IdUser).HasColumnName("id_user");
            entity.Property(e => e.IdRole).HasColumnName("id_role");
            entity.Property(e => e.Login)
                .HasMaxLength(100)
                .HasColumnName("login");
            entity.Property(e => e.Name)
                .HasMaxLength(100)
                .HasColumnName("name");
            entity.Property(e => e.Patronymic)
                .HasMaxLength(100)
                .HasColumnName("patronymic");
            entity.Property(e => e.Surname)
                .HasMaxLength(100)
                .HasColumnName("surname");

            entity.HasOne(d => d.IdRoleNavigation).WithMany(p => p.Users)
                .HasForeignKey(d => d.IdRole)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("user_id_role_fkey");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
