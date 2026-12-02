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
    /// Логика взаимодействия для LoginWindow.xaml
    /// </summary>
    public partial class LoginWindow : Window
    {
        public LoginWindow()
        {
            InitializeComponent();
        }
        private void LoginBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                string login = LoginTextBox.Text?.Trim() ?? string.Empty;
                // Проверка на пустой ввод логина
                if (string.IsNullOrEmpty(login))
                {
                    MessageBox.Show("Введите логин пользователя.", "Ошибка ввода", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }
                       
                // Поиск пользователя в базе данных
                using DBContext db = new DBContext();
                User? user = db.Users.FirstOrDefault(u => u.Login == login);

                if (user == null)
                {
                    MessageBox.Show($"Пользователь с логином «{login}» не найден в базе данных.",
                        "Ошибка авторизации", MessageBoxButton.OK, MessageBoxImage.Error);
                    return;
                }

                // Сохранение идентификатора авторизованного пользователя и возврат в каталог
                App.CurrentUserId = user.IdUser;
                MessageBox.Show($"Добро пожаловать, {user.Surname} {user.Name} {user.Patronymic}!",
                    "Успешный вход", MessageBoxButton.OK, MessageBoxImage.Information);

                DialogResult = true;
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка подключения к БД: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BackBtn_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false;
            Close();
        }
    }
}
