using BookShop.Models;
using Microsoft.EntityFrameworkCore;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Documents;
using System.Windows.Media;
using System.Windows.Media.Imaging;

namespace BookShop
{
    public partial class TovariWindow : Window
    {
        DBContext db = new DBContext();
        User currentUser;
        List<Tovari> tovariList = new List<Tovari>();

        public TovariWindow(User user)
        {
            InitializeComponent();

            currentUser = user;

            Fio.Text = "Гость";

            DobavButton.Visibility = Visibility.Collapsed;
            UdalButton.Visibility = Visibility.Collapsed;
            ZakazButton.Visibility = Visibility.Collapsed;
            Poisk.Visibility = Visibility.Collapsed;
            Sort.Visibility = Visibility.Collapsed;
            Filter.Visibility = Visibility.Collapsed;

            if (currentUser != null)
            {
                if (currentUser.RoleId == 1)
                {
                    DobavButton.Visibility = Visibility.Visible;
                    UdalButton.Visibility = Visibility.Visible;
                }

                if (currentUser.RoleId == 1 || currentUser.RoleId == 2)
                {
                    ZakazButton.Visibility = Visibility.Visible;
                    Poisk.Visibility = Visibility.Visible;
                    Sort.Visibility = Visibility.Visible;
                    Filter.Visibility = Visibility.Visible;
                }
            }

            List<string> sortList = new List<string>()
            {
                "Без сортировки",
                "Цена по возрастанию",
                "Цена по убыванию",
                "Количество по возрастанию",
                "Количество по убыванию"
            };

            List<string> filterList = new List<string>()
            {
                "Все диапазоны",
                "0–12,99%",
                "13–16,99%",
                "17% и более"
            };

            Sort.ItemsSource = sortList;
            Filter.ItemsSource = filterList;

            Filter.SelectedIndex = 0;
            Sort.SelectedIndex = 0;
        }

        private void Izmenenie(object sender, RoutedEventArgs e)
        {
            if (Sort != null && Sort.SelectedIndex > -1)
                LoadData();
        }

        private void LoadData()
        {
            db.ChangeTracker.Clear();

            tovariList = db.Tovaris.ToList();

            TovarList.Items.Clear();

            if (Filter.SelectedIndex == 1)
                tovariList = tovariList.Where(w => w.Skidka < 13).ToList();

            if (Filter.SelectedIndex == 2)
                tovariList = tovariList.Where(w => w.Skidka >= 13 && w.Skidka < 17).ToList();

            if (Filter.SelectedIndex == 3)
                tovariList = tovariList.Where(w => w.Skidka >= 17).ToList();

            if (Sort.SelectedIndex == 1)
                tovariList = tovariList.OrderBy(o => o.Price).ToList();

            if (Sort.SelectedIndex == 2)
                tovariList = tovariList.OrderByDescending(o => o.Price).ToList();

            if (Sort.SelectedIndex == 3)
                tovariList = tovariList.OrderBy(o => o.Count).ToList();

            if (Sort.SelectedIndex == 4)
                tovariList = tovariList.OrderByDescending(o => o.Count).ToList();

            List<Tovari> list = new List<Tovari>();

            foreach (Tovari t in tovariList)
            {
                string category = db.Categories.Find(t.CategoryId).Name;
                string post = db.Postavshiks.Find(t.PostavshikId).Name;
                string proizv = db.Proizvoditels.Find(t.ProizvoditelId).Name;
                string ed = db.EdIzms.Find(t.EdIzmId).Name;

                string text = t.Article + " " + t.Name + " " + category + " " + t.Description + " " + post + " " + proizv + " " + ed;

                if (text.ToLower().Contains(Poisk.Text.ToLower()))
                {
                    list.Add(t);

                    ListBoxItem item = new ListBoxItem();

                    StackPanel panel = new StackPanel();
                    panel.Orientation = Orientation.Horizontal;

                    Image photo = new Image();
                    photo.Width = 190;
                    photo.Height = 180;
                    photo.Margin = new Thickness(10);
                    photo.Stretch = Stretch.Uniform;

                    string put = System.IO.Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images", "picture.png");

                    if (t.Photo != null && t.Photo != "")
                    {
                        string photoPut = System.IO.Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images", t.Photo);

                        if (System.IO.File.Exists(photoPut))
                            put = photoPut;
                    }

                    if (System.IO.File.Exists(put))
                        photo.Source = new BitmapImage(new Uri(put));

                    StackPanel info = new StackPanel();
                    info.Width = 500;
                    info.Margin = new Thickness(10);
                    info.VerticalAlignment = VerticalAlignment.Center;

                    TextBlock name = new TextBlock();
                    name.Text = category + " | " + t.Name;
                    name.FontWeight = FontWeights.Bold;
                    name.TextWrapping = TextWrapping.Wrap;

                    TextBlock opisanie = new TextBlock();
                    opisanie.Text = "Описание товара: " + t.Description;
                    opisanie.TextWrapping = TextWrapping.Wrap;

                    TextBlock proizvoditel = new TextBlock();
                    proizvoditel.Text = "Производитель: " + proizv;

                    TextBlock postavshik = new TextBlock();
                    postavshik.Text = "Поставщик: " + post;

                    StackPanel cenaPanel = new StackPanel();
                    cenaPanel.Orientation = Orientation.Horizontal;

                    TextBlock cenaText = new TextBlock();
                    cenaText.Text = "Цена: ";

                    TextBlock cena = new TextBlock();
                    cena.Text = t.Price.ToString("F2") + " руб.";

                    cenaPanel.Children.Add(cenaText);
                    cenaPanel.Children.Add(cena);

                    if (t.Skidka > 0)
                    {
                        cena.Foreground = Brushes.Red;
                        cena.TextDecorations = TextDecorations.Strikethrough;

                        decimal novayaCena = t.Price * (100 - Convert.ToDecimal(t.Skidka)) / 100;

                        TextBlock novaya = new TextBlock();
                        novaya.Text = novayaCena.ToString("F2") + " руб.";
                        novaya.Foreground = Brushes.Black;
                        novaya.Margin = new Thickness(10, 0, 0, 0);

                        cenaPanel.Children.Add(novaya);
                    }

                    TextBlock edIzm = new TextBlock();
                    edIzm.Text = "Единица измерения: " + ed;

                    TextBlock kolvo = new TextBlock();
                    kolvo.Text = "Количество на складе: " + t.Count;

                    info.Children.Add(name);
                    info.Children.Add(opisanie);
                    info.Children.Add(proizvoditel);
                    info.Children.Add(postavshik);
                    info.Children.Add(cenaPanel);
                    info.Children.Add(edIzm);
                    info.Children.Add(kolvo);

                    TextBlock skidka = new TextBlock();
                    skidka.Text = "Действующая скидка\n" + t.Skidka + "%";
                    skidka.Width = 140;
                    skidka.TextAlignment = TextAlignment.Center;
                    skidka.VerticalAlignment = VerticalAlignment.Center;

                    panel.Children.Add(photo);
                    panel.Children.Add(info);
                    panel.Children.Add(skidka);

                    if (t.Skidka > 25)
                        item.Background = new SolidColorBrush(Color.FromRgb(35, 225, 239));

                    if (t.Count == 0)
                        item.Background = Brushes.LightGray;

                    item.Content = panel;
                    TovarList.Items.Add(item);
                }
            }

            tovariList = list;
        }

        private void Dobav(object sender, RoutedEventArgs e)
        {
            if (currentUser != null && currentUser.RoleId == 1)
            {
                TovarWindow tw = new TovarWindow(currentUser, null);
                tw.ShowDialog();

                LoadData();
            }
        }

        private void Redakt(object sender, RoutedEventArgs e)
        {
            if (currentUser != null && currentUser.RoleId == 1)
            {
                if (TovarList.SelectedIndex > -1)
                {
                    Tovari tovar = tovariList[TovarList.SelectedIndex];

                    TovarWindow tw = new TovarWindow(currentUser, tovar);
                    tw.ShowDialog();

                    LoadData();
                }
            }
        }

        private void Udal(object sender, RoutedEventArgs e)
        {
            if (currentUser != null && currentUser.RoleId == 1)
            {
                if (TovarList.SelectedIndex > -1)
                {
                    Tovari tovar = tovariList[TovarList.SelectedIndex];

                    if (db.SostavZakazas.Any(a => a.Article == tovar.Article))
                        MessageBox.Show("Товар присутствует в заказе", "Удаление товара");
                    else
                    {
                        db.Tovaris.Remove(tovar);
                        db.SaveChanges();

                        LoadData();
                    }
                }
                else
                    MessageBox.Show("Выберите товар", "Удаление товара");
            }
        }

        private void Zakaz(object sender, RoutedEventArgs e)
        {
            if (currentUser != null)
            {
                if (currentUser.RoleId == 1 || currentUser.RoleId == 2)
                {
                    ZakaziWindow zw = new ZakaziWindow(currentUser);
                    zw.ShowDialog();
                }
            }
        }

        private void Vihod(object sender, RoutedEventArgs e)
        {
            LoginWindow lw = new LoginWindow();
            lw.Show();

            Close();
        }
    }
}