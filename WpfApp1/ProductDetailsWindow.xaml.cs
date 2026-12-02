using Microsoft.EntityFrameworkCore;
using System.Text;
using System.Text.RegularExpressions;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using WpfApp1.Models;

namespace WpfApp1
{
    /// <summary>
    /// Логика взаимодействия для ProductDetailsWindow.xaml
    /// </summary>
    public partial class ProductDetailsWindow : Window
    {
        private readonly int _productId;
        private decimal _unitPrice;

        private class SizeChoice
        {
            public StockItem Stock { get; set; } = null!;
            public string DisplayText => $"Размер {Stock.IdSizeNavigation.Size1:0.##} (остаток: {Stock.QuantityForOrder} пар)";
        }

        public ProductDetailsWindow(int productId)
        {
            InitializeComponent();
            _productId = productId;
            LoadProductFromDb();
        }

        private void LoadProductFromDb()
        {
            try
            {
                using DBContext db = new DBContext();
                Product? product = db.Products
                    .Include(p => p.IdCategoryNavigation)
                    .Include(p => p.IdProductionNavigation)
                    .FirstOrDefault(p => p.IdProduct == _productId);

                if (product == null)
                {
                    MessageBox.Show("Выбранный товар не найден в базе данных.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                    Close();
                    return;
                }

                // Расчет цены с учетом скидки 25% за прошлый календарный месяц
                DateTime now = DateTime.Now;
                DateTime startCurrentMonth = new DateTime(now.Year, now.Month, 1);
                DateTime startPrevMonth = startCurrentMonth.AddMonths(-1);

                bool hasOrdersPrevMonth = db.Orders.Any(o =>
                    o.ProductName == product.ProductName &&
                    o.IdProduction == product.IdProduction &&
                    o.DataOrder >= startPrevMonth &&
                    o.DataOrder < startCurrentMonth);

                _unitPrice = hasOrdersPrevMonth ? product.Price : Math.Round(product.Price * 0.75m, 2);

                NameText.Text = product.ProductName;
                ProductionText.Text = $"Производство: {product.IdProductionNavigation.Production1}";
                CategoryText.Text = $"Категория: {product.IdCategoryNavigation.Category1}";
                PriceText.Text = hasOrdersPrevMonth
                    ? $"Цена: {_unitPrice:N2} руб."
                    : $"Цена со скидкой 25%: {_unitPrice:N2} руб.";
                CompositionText.Text = $"Состав: {product.Composition}";
                DescriptionText.Text = $"Описание: {product.Description}";

                LoadImageSafe(product.Img);

                // Загрузка всего размерного ряда и фильтрация доступных для заказа размеров
                var stocks = db.StockItems
                    .Include(s => s.IdSizeNavigation)
                    .Where(s => s.ProductName == product.ProductName && s.IdProduction == product.IdProduction)
                    .OrderBy(s => s.IdSizeNavigation.Size1)
                    .ToList();

                AllSizesText.Text = stocks.Any()
                    ? $"Размерный ряд: {string.Join(", ", stocks.Select(s => s.IdSizeNavigation.Size1.ToString("0.##")))}"
                    : "Размерный ряд: нет данных";

                var availableChoices = stocks
                    .Where(s => s.QuantityForOrder > 0)
                    .Select(s => new SizeChoice { Stock = s })
                    .ToList();

                AvailableSizesBox.ItemsSource = availableChoices;
                if (availableChoices.Any())
                {
                    AvailableSizesBox.SelectedIndex = 0;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки карточки товара из БД: {ex.Message}", "Ошибка БД", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        // Загружает фотографию товара или заглушку picture.png без риска сбоя.
    
        private void LoadImageSafe(string? imgName)
        {
            try
            {
                string baseDir = AppDomain.CurrentDomain.BaseDirectory;
                string cleanName = imgName?.Trim() ?? string.Empty;
                string path1 = System.IO.Path.Combine(baseDir, "Images", "Images1", cleanName);
                string path2 = System.IO.Path.Combine(baseDir, "Images", cleanName);
                string fallback = System.IO.Path.Combine(baseDir, "Images", "picture.png");

                string target = System.IO.File.Exists(path1) ? path1 : (System.IO.File.Exists(path2) ? path2 : fallback);
                if (System.IO.File.Exists(target))
                {
                    BitmapImage bmp = new BitmapImage();
                    bmp.BeginInit();
                    bmp.UriSource = new Uri(target, UriKind.Absolute);
                    bmp.CacheOption = BitmapCacheOption.OnLoad;
                    bmp.EndInit();
                    ProductImg.Source = bmp;
                }
            }
            catch
            {
                // Игнорируем ошибку чтения файла картинки
            }
        }

        // Блокирует ввод любых символов, кроме цифр, в поле количества пар.
        private void QuantityBox_PreviewTextInput(object sender, TextCompositionEventArgs e)
        {
            e.Handled = !Regex.IsMatch(e.Text, "^[0-9]+$");
        }

        // Валидирует остаток и добавляет выбранную позицию в текущий заказ пользователя в БД.
        private void AddToCartBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                if (AvailableSizesBox.SelectedItem is not SizeChoice selectedChoice)
                {
                    MessageBox.Show("Нет доступных для заказа размеров данной модели.", "Внимание", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                if (!int.TryParse(QuantityBox.Text, out int qty) || qty <= 0)
                {
                    MessageBox.Show("Введите корректное количество пар (целое число больше 0).", "Ошибка ввода", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                using DBContext db = new DBContext();
                Product? product = db.Products.FirstOrDefault(p => p.IdProduct == _productId);
                StockItem? actualStock = db.StockItems.FirstOrDefault(s => s.IdStockItem == selectedChoice.Stock.IdStockItem);
                if (product == null || actualStock == null)
                {
                    return;
                }

                int userId = App.CurrentUserId!.Value;

                // Проверяем, добавлял ли пользователь этот же размер в текущий неподтвержденный заказ
                Order? existingRow = db.Orders.FirstOrDefault(o =>
                    o.IdUser == userId &&
                    o.DataOrder == App.DraftOrderDate &&
                    o.ProductName == product.ProductName &&
                    o.IdProduction == product.IdProduction &&
                    o.IdSize == actualStock.IdSize);

                int alreadyOrdered = existingRow?.Quantity ?? 0;
                if (qty + alreadyOrdered > actualStock.QuantityForOrder)
                {
                    MessageBox.Show($"Недостаточно товара на складе. Доступно: {actualStock.QuantityForOrder} пар (уже в заказе: {alreadyOrdered}).",
                        "Превышен остаток", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                if (existingRow != null)
                {
                    existingRow.Quantity += qty;
                    existingRow.Price = _unitPrice;
                }
                else
                {
                    int draftNumber = db.Orders
                        .Where(o => o.IdUser == userId && o.DataOrder == App.DraftOrderDate)
                        .Select(o => (int?)o.NumberOrder)
                        .FirstOrDefault() ?? (db.Orders.Any() ? db.Orders.Max(o => o.NumberOrder) + 1 : 1);

                    db.Orders.Add(new Order
                    {
                        NumberOrder = draftNumber,
                        DataOrder = App.DraftOrderDate,
                        IdUser = userId,
                        IdCategory = product.IdCategory,
                        ProductName = product.ProductName,
                        IdProduction = product.IdProduction,
                        IdSize = actualStock.IdSize,
                        Quantity = qty,
                        Price = _unitPrice
                    });
                }

                db.SaveChanges();
                MessageBox.Show("Товар успешно добавлен в текущий заказ!", "Заказ обновлен", MessageBoxButton.OK, MessageBoxImage.Information);
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при добавлении товара в заказ: {ex.Message}", "Ошибка БД", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BackBtn_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}