using System.Windows;
using System.Windows.Controls;
using BookShop.Models;
using Microsoft.EntityFrameworkCore;

namespace BookShop
{
    public partial class ZakaziWindow : Window
    {
        DBContext db = new DBContext();
        User currentUser;
        List<Zakazi> zakaziList = new List<Zakazi>();

        public ZakaziWindow(User user)
        {
            InitializeComponent();

            currentUser = user;

            if (currentUser.RoleId != 1)
            {
                DobavButton.Visibility = Visibility.Collapsed;
                UdalButton.Visibility = Visibility.Collapsed;
            }

            LoadData();
        }

        private void LoadData()
        {
            db.ChangeTracker.Clear();

            zakaziList = db.Zakazis.ToList();

            ZakazList.Items.Clear();

            foreach (Zakazi z in zakaziList)
            {
                string status = db.Statuses.Find(z.StatusId).Name;

                List<string> articleList = db.SostavZakazas.Where(w => w.ZakazId == z.IdZakaz).Select(s => s.Article).ToList();

                string article = "";

                foreach (string acticle in articleList)
                {
                    if (article != "")
                        article += ", ";

                    article += acticle;
                }

                ListBoxItem item = new ListBoxItem();

                StackPanel panel = new StackPanel();
                panel.Orientation = Orientation.Horizontal;

                TextBlock info = new TextBlock();
                info.Width = ZakazList.Width - 200;
                info.Margin = new Thickness(10);
                info.Text = "Артикул заказа: " + article + "\n" +
                    "Статус заказа: " + status + "\n" +
                    "Адрес пункта выдачи: " + z.AdressVidahi + "\n" +
                    "Дата заказа: " + z.DateZakaza;
                info.TextWrapping = TextWrapping.Wrap;

                TextBlock data = new TextBlock();
                data.Text = "Дата доставки:\n" + z.DateDostavka;
                data.Width = 140;
                data.TextAlignment = TextAlignment.Center;
                data.VerticalAlignment = VerticalAlignment.Center;

                panel.Children.Add(info);
                panel.Children.Add(data);

                item.Content = panel;
                ZakazList.Items.Add(item);
            }
        }

        private void Dobav(object sender, RoutedEventArgs e)
        {
            if (currentUser.RoleId == 1)
            {
                ZakazWindow zw = new ZakazWindow(currentUser, null);
                zw.ShowDialog();

                LoadData();
            }
        }

        private void Redakt(object sender, RoutedEventArgs e)
        {
            if (currentUser.RoleId == 1)
            {
                if (ZakazList.SelectedIndex > -1)
                {
                    Zakazi zakaz = zakaziList[ZakazList.SelectedIndex];

                    ZakazWindow zw = new ZakazWindow(currentUser, zakaz);
                    zw.ShowDialog();

                    LoadData();
                }
            }
        }

        private void Udal(object sender, RoutedEventArgs e)
        {
            if (currentUser.RoleId == 1)
            {
                if (ZakazList.SelectedIndex > -1)
                {
                    Zakazi zakaz = zakaziList[ZakazList.SelectedIndex];

                    List<SostavZakaza> sostavList = db.SostavZakazas.Where(w => w.ZakazId == zakaz.IdZakaz).ToList();

                    db.SostavZakazas.RemoveRange(sostavList);
                    db.Zakazis.Remove(zakaz);
                    db.SaveChanges();

                    LoadData();
                }
                else
                    MessageBox.Show("Выберите заказ", "Удаление заказа");
            }
        }

        private void Nazad(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}