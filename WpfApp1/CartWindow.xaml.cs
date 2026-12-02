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
    /// Логика взаимодействия для CartWindow.xaml
    /// </summary>
    public partial class CartWindow : Window
    {
        private class OrderRowDisplay
        {
            public int IdOrder { get; set; }
            public string ProductName { get; set; } = string.Empty;
            public string ProductionName { get; set; } = string.Empty;
            public decimal SizeValue { get; set; }
            public int Quantity { get; set; }
            public decimal Price { get; set; }
            public decimal RowTotal => Price * Quantity;
        }

        public CartWindow()
        {
            InitializeComponent();
            LoadCurrentOrderFromDb();
        }
        private void LoadCurrentOrderFromDb()
        {
            try
            {
                using DBContext db = new DBContext();
                int userId = App.CurrentUserId!.Value;

                var rows = db.Orders
                    .Include(o => o.IdProductionNavigation)
                    .Include(o => o.IdSizeNavigation)
                    .Where(o => o.IdUser == userId && o.DataOrder == App.DraftOrderDate)
                    .Select(o => new OrderRowDisplay
                    {
                        IdOrder = o.IdOrder,
                        ProductName = o.ProductName,
                        ProductionName = o.IdProductionNavigation.Production1,
                        SizeValue = o.IdSizeNavigation.Size1,
                        Quantity = o.Quantity,
                        Price = o.Price
                    })
                    .ToList();

                CartGrid.ItemsSource = rows;
                TotalSumText.Text = $"Итоговая сумма заказа: {rows.Sum(r => r.RowTotal):N2} руб.";
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки заказа из БД: {ex.Message}", "Ошибка БД", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        // Удаляет выбранную позицию из формируемого заказа в БД
        private void RemoveItemBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                if (CartGrid.SelectedItem is not OrderRowDisplay selected)
                {
                    MessageBox.Show("Выберите позицию в таблице для удаления.", "Внимание", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                using DBContext db = new DBContext();
                Order? entity = db.Orders.FirstOrDefault(o => o.IdOrder == selected.IdOrder);
                if (entity != null)
                {
                    db.Orders.Remove(entity);
                    db.SaveChanges();
                }

                LoadCurrentOrderFromDb();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка удаления позиции из БД: {ex.Message}", "Ошибка БД", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        // Подтверждает заказ: фиксирует дату, присваивает номер и списывает остатки в таблице stock_item
        private void ConfirmOrderBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                using DBContext db = new DBContext();
                using var transaction = db.Database.BeginTransaction();

                int userId = App.CurrentUserId!.Value;
                var draftRows = db.Orders
                    .Where(o => o.IdUser == userId && o.DataOrder == App.DraftOrderDate)
                    .ToList();

                if (!draftRows.Any())
                {
                    MessageBox.Show("Ваш заказ пуст. Выберите товары в каталоге перед подтверждением.",
                        "Пустой заказ", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                int nextNumber = (db.Orders
                    .Where(o => o.DataOrder != App.DraftOrderDate)
                    .Select(o => (int?)o.NumberOrder)
                    .Max() ?? 0) + 1;

                DateTime confirmDate = DateTime.Now;

                foreach (Order row in draftRows)
                {
                    StockItem? stock = db.StockItems.FirstOrDefault(s =>
                        s.ProductName == row.ProductName &&
                        s.IdProduction == row.IdProduction &&
                        s.IdSize == row.IdSize);

                    if (stock == null || stock.QuantityForOrder < row.Quantity)
                    {
                        throw new InvalidOperationException($"Товар «{row.ProductName}» недоступен в нужном количестве на складе.");
                    }

                    // Пересчет количества доступных товаров в базе данных
                    stock.QuantityForOrder -= row.Quantity;
                    row.NumberOrder = nextNumber;
                    row.DataOrder = confirmDate;
                }

                db.SaveChanges();
                transaction.Commit();

                MessageBox.Show($"Заказ №{nextNumber} успешно оформлен и сохранен в базе данных!",
                    "Заказ оформлен", MessageBoxButton.OK, MessageBoxImage.Information);
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при оформлении заказа: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

       
        // Отменяет оформление заказа после подтверждения пользователем и удаляет черновик из БД        
        private void CancelOrderBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                MessageBoxResult answer = MessageBox.Show("Вы уверены, что хотите отказаться от заказа? Все добавленные товары будут удалены.",
                    "Подтверждение отмены заказа", MessageBoxButton.YesNo, MessageBoxImage.Warning);

                if (answer != MessageBoxResult.Yes)
                {
                    return;
                }

                using DBContext db = new DBContext();
                int userId = App.CurrentUserId!.Value;
                var draftRows = db.Orders
                    .Where(o => o.IdUser == userId && o.DataOrder == App.DraftOrderDate)
                    .ToList();

                db.Orders.RemoveRange(draftRows);
                db.SaveChanges();
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при отмене заказа: {ex.Message}", "Ошибка БД", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BackBtn_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}