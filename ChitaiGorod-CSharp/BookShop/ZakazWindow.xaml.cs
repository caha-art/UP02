using System.Windows;
using System.Windows.Controls;
using BookShop.Models;
using Microsoft.EntityFrameworkCore;

namespace BookShop
{
    public partial class ZakazWindow : Window
    {
        DBContext db = new DBContext();
        User currentUser;
        Zakazi zakaz;

        List<Tovari> tovariList = new List<Tovari>();
        List<Status> statusList = new List<Status>();
        List<Adress> adressList = new List<Adress>();
        List<User> userList = new List<User>();

        SostavZakaza sostav;

        public ZakazWindow(User user, Zakazi z)
        {
            InitializeComponent();

            currentUser = user;
            zakaz = z;

            tovariList = db.Tovaris.ToList();
            ArticleBox.ItemsSource = tovariList.Select(s => s.Article).ToList();

            statusList = db.Statuses.ToList();
            StatusBox.ItemsSource = statusList.Select(s => s.Name).ToList();

            adressList = db.Adresses.ToList();
            AdressBox.ItemsSource = adressList.Select(s => s.Id).ToList();

            userList = db.Users.Where(w => w.RoleId == 3).ToList();
            ClientBox.ItemsSource = userList.Select(s => s.Famil).ToList();

            DateBox.SelectedDate = DateTime.Today;
            CountBox.Text = "1";

            if (zakaz != null)
            {
                Title = "Редактирование заказа";

                sostav = db.SostavZakazas.FirstOrDefault(f => f.ZakazId == zakaz.IdZakaz);

                if (sostav != null)
                {
                    ArticleBox.SelectedIndex = tovariList.FindIndex(f => f.Article == sostav.Article);
                    CountBox.Text = Convert.ToString(sostav.Count);
                }

                StatusBox.SelectedIndex = statusList.FindIndex(f => f.Id == zakaz.StatusId);
                AdressBox.SelectedIndex = adressList.FindIndex(f => f.Id == zakaz.AdressVidahi);
                ClientBox.SelectedIndex = userList.FindIndex(f => f.Id == zakaz.ClientId);

                DateBox.SelectedDate = zakaz.DateZakaza.ToDateTime(TimeOnly.MinValue);

                if (zakaz.DateDostavka != null)
                    VidachaBox.SelectedDate = zakaz.DateDostavka.Value.ToDateTime(TimeOnly.MinValue);
            }
            else
                Title = "Добавление заказа";
        }

        private void Sohranit(object sender, RoutedEventArgs e)
        {
            if (currentUser.RoleId == 1)
            {
                if (ArticleBox.SelectedIndex < 0 || StatusBox.SelectedIndex < 0 || AdressBox.SelectedIndex < 0 || ClientBox.SelectedIndex < 0 || DateBox.SelectedDate == null || CountBox.Text == "")
                    MessageBox.Show("Заполните все поля", "Сохранение заказа");
                else
                {
                    int count = Convert.ToInt32(CountBox.Text);

                    if (count <= 0)
                        MessageBox.Show("Количество должно быть больше нуля", "Сохранение заказа");
                    else if (VidachaBox.SelectedDate < DateBox.SelectedDate)
                        MessageBox.Show("Дата выдачи не может быть раньше даты заказа", "Сохранение заказа");
                    else
                    {
                        Zakazi z = new Zakazi();

                        if (zakaz != null)
                            z = db.Zakazis.Find(zakaz.IdZakaz);

                        z.StatusId = statusList[StatusBox.SelectedIndex].Id;
                        z.AdressVidahi = adressList[AdressBox.SelectedIndex].Id;
                        z.ClientId = userList[ClientBox.SelectedIndex].Id;
                        z.DateZakaza = DateOnly.FromDateTime(DateBox.SelectedDate.Value);

                        if (VidachaBox.SelectedDate != null)
                            z.DateDostavka = DateOnly.FromDateTime(VidachaBox.SelectedDate.Value);
                        else
                            z.DateDostavka = null;

                        if (zakaz == null)
                            db.Zakazis.Add(z);

                        db.SaveChanges();

                        if (sostav == null)
                        {
                            sostav = new SostavZakaza();
                            sostav.ZakazId = z.IdZakaz;
                            sostav.Article = tovariList[ArticleBox.SelectedIndex].Article;
                            sostav.Count = count;

                            db.SostavZakazas.Add(sostav);
                        }
                        else
                        {
                            sostav.Article = tovariList[ArticleBox.SelectedIndex].Article;
                            sostav.Count = count;
                        }

                        db.SaveChanges();

                        Close();
                    }
                }
            }
        }

        private void Chislo(object sender, System.Windows.Input.TextCompositionEventArgs e)
        {
            e.Handled = !char.IsDigit(e.Text[0]);
        }

        private void Nazad(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}