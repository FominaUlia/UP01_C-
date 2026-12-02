using System;
using System.Collections.Generic;

namespace WpfApp1.Models;

public partial class Order
{
    public int IdOrder { get; set; }

    public int NumberOrder { get; set; }

    public DateTime DataOrder { get; set; }

    public int IdUser { get; set; }

    public int IdCategory { get; set; }

    public string ProductName { get; set; } = null!;

    public int IdProduction { get; set; }

    public int IdSize { get; set; }

    public int Quantity { get; set; }

    public decimal Price { get; set; }

    public virtual Category IdCategoryNavigation { get; set; } = null!;

    public virtual Production IdProductionNavigation { get; set; } = null!;

    public virtual Size IdSizeNavigation { get; set; } = null!;

    public virtual User IdUserNavigation { get; set; } = null!;
}
