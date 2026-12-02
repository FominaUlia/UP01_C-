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
    /// Логика взаимодействия для OrdersWindow.xaml
    /// </summary>
    public partial class OrdersWindow : Window
    {
        private class OrderHeaderRow
        {
            public int NumberOrder { get; set; }
            public DateTime OrderDate { get; set; }
            public string ClientFullName { get; set; } = string.Empty;
            public decimal TotalSum { get; set; }
        }

        private class OrderItemRow
        {
            public int IdOrder { get; set; }
            public string ProductName { get; set; } = string.Empty;
            public string ProductionName { get; set; } = string.Empty;
            public decimal SizeValue { get; set; }
            public int Quantity { get; set; }
            public decimal Price { get; set; }
            public decimal RowTotal => Price * Quantity;
        }

        public OrdersWindow()
        {
            InitializeComponent();
            LoadOrdersFromDb();
        }

       
        // Загружает список подтвержденных заказов из БД и настраивает права интерфейса по роли пользователя
        private void LoadOrdersFromDb()
        {
            try
            {
                using DBContext db = new DBContext();

                // Проверка роли текущего пользователя в БД: 1 — Администратор, 2 — Менеджер
                User? currentUser = db.Users.FirstOrDefault(u => u.IdUser == App.CurrentUserId);
                bool isAdmin = currentUser?.IdRole == 1;

                AdminEditPanel.Visibility = isAdmin ? Visibility.Visible : Visibility.Collapsed;
                DeleteOrderBtn.Visibility = isAdmin ? Visibility.Visible : Visibility.Collapsed;

                var confirmedRows = db.Orders
                    .Include(o => o.IdUserNavigation)
                    .Where(o => o.DataOrder != App.DraftOrderDate)
                    .ToList();

                var groupedOrders = confirmedRows
                    .GroupBy(o => o.NumberOrder)
                    .Select(g =>
                    {
                        var first = g.First();
                        User? client = first.IdUserNavigation;
                        string fio = client != null ? $"{client.Surname} {client.Name} {client.Patronymic}" : "Не указан";

                        return new OrderHeaderRow
                        {
                            NumberOrder = g.Key,
                            OrderDate = first.DataOrder,
                            ClientFullName = fio,
                            TotalSum = g.Sum(x => x.Price * x.Quantity)
                        };
                    })
                    .OrderByDescending(x => x.NumberOrder)
                    .ToList();

                OrdersGrid.ItemsSource = groupedOrders;
                OrderItemsGrid.ItemsSource = null;
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки списка заказов из БД: {ex.Message}", "Ошибка БД", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        // При выборе заказа загружает его товарный состав в нижнюю таблицу
        private void OrdersGrid_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            try
            {
                if (OrdersGrid.SelectedItem is OrderHeaderRow selected)
                {
                    OrderDatePicker.SelectedDate = selected.OrderDate;

                    using DBContext db = new DBContext();
                    var items = db.Orders
                        .Include(o => o.IdProductionNavigation)
                        .Include(o => o.IdSizeNavigation)
                        .Where(o => o.NumberOrder == selected.NumberOrder)
                        .Select(o => new OrderItemRow
                        {
                            IdOrder = o.IdOrder,
                            ProductName = o.ProductName,
                            ProductionName = o.IdProductionNavigation.Production1,
                            SizeValue = o.IdSizeNavigation.Size1,
                            Quantity = o.Quantity,
                            Price = o.Price
                        })
                        .ToList();

                    OrderItemsGrid.ItemsSource = items;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки состава заказа: {ex.Message}", "Ошибка БД", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }


        // Переход в каталог для создания нового заказа
        private void NewOrderBtn_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("Выберите товары и размеры в каталоге, затем перейдите в «Текущий заказ» для его подтверждения.",
                "Создание нового заказа", MessageBoxButton.OK, MessageBoxImage.Information);
            Close();
        }


        // Удаление заказа целиком (доступно только Администратору) с возвратом остатков на склад
        private void DeleteOrderBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                if (OrdersGrid.SelectedItem is not OrderHeaderRow selected)
                {
                    MessageBox.Show("Выберите заказ в верхней таблице для удаления.", "Внимание", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                if (MessageBox.Show($"Вы действительно хотите удалить заказ №{selected.NumberOrder}?",
                    "Подтверждение удаления", MessageBoxButton.YesNo, MessageBoxImage.Warning) != MessageBoxResult.Yes)
                {
                    return;
                }

                using DBContext db = new DBContext();
                var rows = db.Orders.Where(o => o.NumberOrder == selected.NumberOrder).ToList();

                foreach (Order row in rows)
                {
                    StockItem? stock = db.StockItems.FirstOrDefault(s =>
                        s.ProductName == row.ProductName &&
                        s.IdProduction == row.IdProduction &&
                        s.IdSize == row.IdSize);

                    if (stock != null)
                    {
                        stock.QuantityForOrder += row.Quantity;
                    }
                }

                db.Orders.RemoveRange(rows);
                db.SaveChanges();
                LoadOrdersFromDb();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при удалении заказа: {ex.Message}", "Ошибка БД", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
                
        // Изменение даты выбранного заказа (доступно только Администратору)
        private void SaveDateBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                if (OrdersGrid.SelectedItem is not OrderHeaderRow selected || OrderDatePicker.SelectedDate == null)
                {
                    MessageBox.Show("Выберите заказ и новую дату.", "Ошибка ввода", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                using DBContext db = new DBContext();
                var rows = db.Orders.Where(o => o.NumberOrder == selected.NumberOrder).ToList();
                foreach (Order row in rows)
                {
                    row.DataOrder = OrderDatePicker.SelectedDate.Value;
                }

                db.SaveChanges();
                MessageBox.Show("Дата заказа успешно обновлена в базе данных.", "Сохранено", MessageBoxButton.OK, MessageBoxImage.Information);
                LoadOrdersFromDb();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при обновлении даты заказа: {ex.Message}", "Ошибка БД", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        // Удаление отдельной позиции из заказа (доступно только Администратору)
        private void DeletePositionBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                if (OrderItemsGrid.SelectedItem is not OrderItemRow selectedPos)
                {
                    MessageBox.Show("Выберите товарную позицию в нижней таблице для удаления.", "Внимание", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                if (MessageBox.Show($"Удалить позицию «{selectedPos.ProductName}» из заказа?",
                    "Подтверждение удаления", MessageBoxButton.YesNo, MessageBoxImage.Warning) != MessageBoxResult.Yes)
                {
                    return;
                }

                using DBContext db = new DBContext();
                Order? entity = db.Orders.FirstOrDefault(o => o.IdOrder == selectedPos.IdOrder);
                if (entity != null)
                {
                    StockItem? stock = db.StockItems.FirstOrDefault(s =>
                        s.ProductName == entity.ProductName &&
                        s.IdProduction == entity.IdProduction &&
                        s.IdSize == entity.IdSize);

                    if (stock != null)
                    {
                        stock.QuantityForOrder += entity.Quantity;
                    }

                    db.Orders.Remove(entity);
                    db.SaveChanges();
                }

                LoadOrdersFromDb();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при удалении позиции из заказа: {ex.Message}", "Ошибка БД", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
        private void BackBtn_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}