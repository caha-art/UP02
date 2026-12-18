using System.Windows;
using System.Windows.Controls;
using BookShop.Models;
using Microsoft.EntityFrameworkCore;

namespace BookShop
{
    public partial class LoginWindow : Window
    {
        DBContext db = new DBContext();
        public LoginWindow()
        {
            InitializeComponent();
        }
        private void Vhod(object sender, RoutedEventArgs e)
        {
            User user = db.Users.FirstOrDefault(f => f.Login == LoginBox.Text && f.Password == PasswordBox.Password);
            if (user == null)
                MessageBox.Show("Неверный логин или пароль", "Вход");
            else
            {
                TovariWindow tw = new TovariWindow(user);
                tw.Show();
                Close();
            }
        }
        private void Gost(object sender, RoutedEventArgs e)
        {
            TovariWindow tw = new TovariWindow(null);
            tw.Show();
            Close();
        }
    }
}
