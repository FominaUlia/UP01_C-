using System;
using System.Collections.Generic;

namespace WpfApp1.Models;

public partial class Product
{
    public int IdProduct { get; set; }

    public int IdCategory { get; set; }

    public int IdSubcategory { get; set; }

    public string Img { get; set; } = null!;

    public string ProductName { get; set; } = null!;

    public int IdProduction { get; set; }

    public string Description { get; set; } = null!;

    public string Composition { get; set; } = null!;

    public decimal Price { get; set; }

    public virtual Category IdCategoryNavigation { get; set; } = null!;

    public virtual Production IdProductionNavigation { get; set; } = null!;

    public virtual Subcategory IdSubcategoryNavigation { get; set; } = null!;
}
