using System;
using System.Collections.Generic;

namespace WpfApp1.Models;

public partial class Production
{
    public int IdProduction { get; set; }

    public string Production1 { get; set; } = null!;

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();

    public virtual ICollection<Product> Products { get; set; } = new List<Product>();

    public virtual ICollection<StockItem> StockItems { get; set; } = new List<StockItem>();
}
