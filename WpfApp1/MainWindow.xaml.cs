using Microsoft.EntityFrameworkCore;
using WpfApp1.Models;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;

namespace WpfApp1
{
    /// <summary>
    /// Interaction logic for MainWindow.xaml
    /// </summary>
    public partial class MainWindow : Window
    {
        // Вспомогательная структура для отображения карточки товара в списке по макету
        private class CatalogRow
        {
            public Product Entity { get; set; } = null!;
            public decimal FinalPrice { get; set; }
            public string Header { get; set; } = string.Empty;
            public string CategoryText { get; set; } = string.Empty;
            public string QuantityText { get; set; } = string.Empty;
            public string CompositionText { get; set; } = string.Empty;
            public string PriceText { get; set; } = string.Empty;
            public Brush CardColor { get; set; } = Brushes.White;
            public ImageSource? Photo { get; set; }
        }

        // Кэшированный список товаров, загруженный из базы данных
        private List<CatalogRow> _rows = new List<CatalogRow>();

        public MainWindow()
        {
            InitializeComponent();
            LoadFromDatabase();
        }

        private void LoadFromDatabase()
        {
            try
            {
                using DBContext db = new DBContext();

                //Загрузка справочника категорий для выпадающего списка (с сохранением текущего выбора)
                int? selectedCategoryId = (CategoryComboBox.SelectedItem as Category)?.IdCategory;
                List<Category> categories = new List<Category>
                {
                    new Category { IdCategory = 0, Category1 = "Все категории" }
                };
                categories.AddRange(db.Categories.OrderBy(c => c.IdCategory).ToList());
                CategoryComboBox.ItemsSource = categories;
                CategoryComboBox.SelectedItem = categories.FirstOrDefault(c => c.IdCategory == selectedCategoryId) ?? categories[0];

                //Границы предыдущего календарного месяца для проверки заказов (скидка 25%)
                DateTime now = DateTime.Now;
                DateTime startCurrentMonth = new DateTime(now.Year, now.Month, 1);
                DateTime startPrevMonth = startCurrentMonth.AddMonths(-1);

                //Выборка моделей обуви, складских остатков и подтвержденных заказов за прошлый месяц
                var products = db.Products
                    .Include(p => p.IdCategoryNavigation)
                    .Include(p => p.IdProductionNavigation)
                    .OrderBy(p => p.IdProduct)
                    .ToList();

                var stockItems = db.StockItems.ToList();
                var prevMonthOrders = db.Orders
                    .Where(o => o.DataOrder >= startPrevMonth && o.DataOrder < startCurrentMonth)
                    .ToList();

                //Формирование карточек каталога
                _rows = products.Select(p =>
                {
                    int totalStock = stockItems
                        .Where(s => s.ProductName == p.ProductName && s.IdProduction == p.IdProduction)
                        .Sum(s => s.QuantityForOrder);

                    bool hasDiscount = !prevMonthOrders
                        .Any(o => o.ProductName == p.ProductName && o.IdProduction == p.IdProduction);

                    decimal finalPrice = hasDiscount ? Math.Round(p.Price * 0.75m, 2) : p.Price;

                    return new CatalogRow
                    {
                        Entity = p,
                        FinalPrice = finalPrice,
                        Header = $"{p.IdProductionNavigation.Production1} | {p.ProductName}",
                        CategoryText = $"Категория: {p.IdCategoryNavigation.Category1}",
                        QuantityText = totalStock > 5 ? "Количество: много" : "Количество: мало",
                        CompositionText = $"Состав: {p.Composition}",
                        PriceText = hasDiscount ? $"{finalPrice:N2} руб. (скидка 25%)" : $"{finalPrice:N2} руб.",
                        CardColor = totalStock <= 3
                            ? new SolidColorBrush((Color)ColorConverter.ConvertFromString("#FF8080"))
                            : Brushes.White,
                        Photo = LoadProductPhoto(p.Img)
                    };
                }).ToList();

                UpdateUserHeader();
                ApplyFilters();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Не удалось загрузить каталог товаров из базы данных.\nПодробности: {ex.Message}",
                    "Ошибка загрузки данных", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private ImageSource? LoadProductPhoto(string? imgFileName)
        {
            try
            {
                string baseDir = AppDomain.CurrentDomain.BaseDirectory;
                string cleanName = imgFileName?.Trim() ?? string.Empty;

                string path1 = System.IO.Path.Combine(baseDir, "Images", "Images1", cleanName);
                string path2 = System.IO.Path.Combine(baseDir, "Images", cleanName);
                string fallback = System.IO.Path.Combine(baseDir, "Images", "picture.png");

                string target = System.IO.File.Exists(path1)
                    ? path1
                    : (System.IO.File.Exists(path2) ? path2 : fallback);

                if (!System.IO.File.Exists(target))
                {
                    return null;
                }

                BitmapImage bitmap = new BitmapImage();
                bitmap.BeginInit();
                bitmap.UriSource = new Uri(target, UriKind.Absolute);
                bitmap.CacheOption = BitmapCacheOption.OnLoad;
                bitmap.EndInit();
                return bitmap;
            }
            catch
            {
                // При повреждении файла изображения возвращаем пустое значение без падения программы
                return null;
            }
        }

        private void UpdateUserHeader()
        {
            try
            {
                if (App.CurrentUserId.HasValue)
                {
                    using DBContext db = new DBContext();
                    User? user = db.Users.FirstOrDefault(u => u.IdUser == App.CurrentUserId.Value);
                    if (user != null)
                    {
                        UserFullNameText.Text = $"{user.Surname} {user.Name} {user.Patronymic}";
                        AuthBtn.Content = "Выйти";
                        FilterPanel.Visibility = Visibility.Visible;
                        CartBtn.Visibility = Visibility.Visible;

                        // Количество пар в текущем неподтвержденном заказе пользователя в БД
                        int draftQty = db.Orders
                            .Where(o => o.IdUser == user.IdUser && o.DataOrder == App.DraftOrderDate)
                            .Sum(o => (int?)o.Quantity) ?? 0;
                        CartBtn.Content = $"Текущий заказ ({draftQty})";

                        // Роль 1 — Администратор, Роль 2 — Менеджер
                        OrdersBtn.Visibility = (user.IdRole == 1 || user.IdRole == 2)
                            ? Visibility.Visible
                            : Visibility.Collapsed;
                        return;
                    }
                }

                UserFullNameText.Text = "Гость";
                AuthBtn.Content = "Войти";
                FilterPanel.Visibility = Visibility.Collapsed;
                CartBtn.Visibility = Visibility.Collapsed;
                OrdersBtn.Visibility = Visibility.Collapsed;
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при обновлении данных пользователя из БД: {ex.Message}",
                    "Ошибка профиля", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void ApplyFilters()
        {
            try
            {
                if (_rows == null || ProductsListBox == null)
                {
                    return;
                }

                IEnumerable<CatalogRow> query = _rows;

                // Поиск в реальном времени по наименованию и описанию товара
                string search = SearchTextBox.Text?.Trim().ToLower() ?? string.Empty;
                if (!string.IsNullOrEmpty(search))
                {
                    query = query.Where(r =>
                        r.Entity.ProductName.ToLower().Contains(search) ||
                        r.Entity.Description.ToLower().Contains(search));
                }

                // Фильтрация по выбранной категории
                if (CategoryComboBox.SelectedItem is Category selectedCat && selectedCat.IdCategory != 0)
                {
                    query = query.Where(r => r.Entity.IdCategory == selectedCat.IdCategory);
                }

                // Сортировка по итоговой цене (с учетом скидки)
                if (SortComboBox.SelectedIndex == 1)
                {
                    query = query.OrderBy(r => r.FinalPrice);
                }
                else if (SortComboBox.SelectedIndex == 2)
                {
                    query = query.OrderByDescending(r => r.FinalPrice);
                }

                ProductsListBox.ItemsSource = query.ToList();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при фильтрации списка товаров: {ex.Message}",
                    "Ошибка фильтрации", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void FilterControl_Changed(object sender, EventArgs e)
        {
            ApplyFilters();
        }

        private void AuthBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                if (App.CurrentUserId.HasValue)
                {
                    // Выход из учетной записи и сброс всех установленных фильтров
                    App.CurrentUserId = null;
                    SearchTextBox.Text = string.Empty;
                    CategoryComboBox.SelectedIndex = 0;
                    SortComboBox.SelectedIndex = 0;
                    UpdateUserHeader();
                    ApplyFilters();
                    MessageBox.Show("Вы вышли из учетной записи.", "Выход из системы", MessageBoxButton.OK, MessageBoxImage.Information);
                }
                else
                {
                    // Открытие модального окна авторизации
                    LoginWindow loginWindow = new LoginWindow();
                    if (loginWindow.ShowDialog() == true)
                    {
                        UpdateUserHeader();
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при смене статуса авторизации: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        // Одинарный клик по элементу списка открывает окно просмотра карточки товара.
        private void ProductsListBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            try
            {
                if (ProductsListBox.SelectedItem is CatalogRow selected)
                {
                    ProductsListBox.SelectedItem = null;
                    if (!App.CurrentUserId.HasValue)
                    {
                        MessageBox.Show("Для просмотра карточки товара и оформления заказа выполните вход в систему.",
                        "Требуется авторизация", MessageBoxButton.OK, MessageBoxImage.Information);
                        return;
                    }
                    ProductDetailsWindow detailsWin = new ProductDetailsWindow(selected.Entity.IdProduct);
                    detailsWin.ShowDialog();
                    LoadFromDatabase();
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка открытия карточки товара: {ex.Message}",
                "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
        
        // Открывает окно просмотра и подтверждения текущего заказа
        private void CartBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                CartWindow cartWin = new CartWindow();
                cartWin.ShowDialog();
                LoadFromDatabase();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка открытия окна заказа: {ex.Message}",
                "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
       
        // Открывает окно управления заказами для Менеджера и Администратора
        private void OrdersBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                OrdersWindow ordersWin = new OrdersWindow();
                ordersWin.ShowDialog();
                LoadFromDatabase();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка открытия окна управления заказами: {ex.Message}",
                "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }
}