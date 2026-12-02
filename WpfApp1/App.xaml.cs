using System.Configuration;
using System.Data;
using System.Windows;

namespace WpfApp1
{
    /// <summary>
    /// Interaction logic for App.xaml
    /// </summary>
    public partial class App : Application
    {
        // Идентификатор авторизованного пользователя из таблицы user в БД
        public static int? CurrentUserId { get; set; }

        // Дата-маркер для текущего (неподтвержденного) заказа в таблице order
        public static readonly DateTime DraftOrderDate = new DateTime(2099, 1, 1, 0, 0, 0);
    }
}
