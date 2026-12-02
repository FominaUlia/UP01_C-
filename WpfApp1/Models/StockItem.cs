using System;
using System.Collections.Generic;

namespace WpfApp1.Models;

public partial class StockItem
{
    public int IdStockItem { get; set; }

    public string ProductName { get; set; } = null!;

    public int IdProduction { get; set; }

    public int IdSize { get; set; }

    public int QuantityForOrder { get; set; }

    public virtual Production IdProductionNavigation { get; set; } = null!;

    public virtual Size IdSizeNavigation { get; set; } = null!;
}
