using System.Windows;
using System.Windows.Controls;
using System.Windows.Media.Imaging;
using System.IO;
using Microsoft.Win32;
using BookShop.Models;
using Microsoft.EntityFrameworkCore;

namespace BookShop
{
    public partial class TovarWindow : Window
    {
        DBContext db = new DBContext();
        User currentUser;
        Tovari tovar;

        List<Category> categoryList = new List<Category>();
        List<Postavshik> postList = new List<Postavshik>();
        List<Proizvoditel> proizvList = new List<Proizvoditel>();
        List<EdIzm> edList = new List<EdIzm>();

        string photo = "";
        string photoPut = "";
        string papka = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images");

        public TovarWindow(User user, Tovari t)
        {
            InitializeComponent();

            currentUser = user;
            tovar = t;

            categoryList = db.Categories.ToList();
            CategoryBox.ItemsSource = categoryList.Select(s => s.Name).ToList();

            postList = db.Postavshiks.ToList();
            PostBox.ItemsSource = postList.Select(s => s.Name).ToList();

            proizvList = db.Proizvoditels.ToList();
            ProizvBox.ItemsSource = proizvList.Select(s => s.Name).ToList();

            edList = db.EdIzms.ToList();
            EdBox.ItemsSource = edList.Select(s => s.Name).ToList();

            photo = "picture.png";

            if (tovar != null)
            {
                Title = "Редактирование товара";

                ArticleBox.IsReadOnly = true;
                ArticleBox.Text = tovar.Article;
                NameBox.Text = tovar.Name;
                PriceBox.Text = Convert.ToString(tovar.Price);
                CountBox.Text = Convert.ToString(tovar.Count);
                SkidkaBox.Text = Convert.ToString(tovar.Skidka);
                DescriptionBox.Text = tovar.Description;

                CategoryBox.SelectedIndex = categoryList.FindIndex(f => f.Id == tovar.CategoryId);
                PostBox.SelectedIndex = postList.FindIndex(f => f.Id == tovar.PostavshikId);
                ProizvBox.SelectedIndex = proizvList.FindIndex(f => f.Id == tovar.ProizvoditelId);
                EdBox.SelectedIndex = edList.FindIndex(f => f.Id == tovar.EdIzmId);

                if (tovar.Photo != null && tovar.Photo != "")
                    photo = tovar.Photo;
            }
            else
                Title = "Добавление товара";

            string put = Path.Combine(papka, photo);

            if (!File.Exists(put))
                put = Path.Combine(papka, "picture.png");

            if (File.Exists(put))
                PokazPhoto(put);
        }

        private void PokazPhoto(string put)
        {
            BitmapImage image = new BitmapImage();
            image.BeginInit();
            image.CacheOption = BitmapCacheOption.OnLoad;
            image.UriSource = new Uri(put);
            image.EndInit();

            PhotoImage.Source = image;
        }

        private void VibPhoto(object sender, RoutedEventArgs e)
        {
            OpenFileDialog dialog = new OpenFileDialog();
            dialog.Filter = "Изображения|*.jpg;*.jpeg;*.png";

            if (dialog.ShowDialog() == true)
            {
                BitmapImage image = new BitmapImage(new Uri(dialog.FileName));

                if (image.PixelWidth > 300 || image.PixelHeight > 200)
                    MessageBox.Show("Размер фотографии не должен превышать 300 на 200 пикселей", "Выбор фотографии");
                else
                {
                    photoPut = dialog.FileName;
                    PokazPhoto(photoPut);
                }
            }
        }

        private void Sohranit(object sender, RoutedEventArgs e)
        {
            if (ArticleBox.Text == "" || NameBox.Text == "" || PriceBox.Text == "" || CountBox.Text == "" || SkidkaBox.Text == "" || DescriptionBox.Text == "" || CategoryBox.SelectedIndex < 0 || PostBox.SelectedIndex < 0 || ProizvBox.SelectedIndex < 0 || EdBox.SelectedIndex < 0)
                MessageBox.Show("Заполните все поля", "Сохранение товара");
            else
            {
                decimal price = Convert.ToDecimal(PriceBox.Text);
                int count = Convert.ToInt32(CountBox.Text);
                int skidka = Convert.ToInt32(SkidkaBox.Text);

                if (price < 0 || count < 0 || skidka < 0 || skidka > 100)
                    MessageBox.Show("Проверьте цену, количество и скидку", "Сохранение товара");
                else if (tovar == null && db.Tovaris.Any(a => a.Article == ArticleBox.Text))
                    MessageBox.Show("Артикул уже существует", "Сохранение товара");
                else
                {
                    Tovari newTovar = new Tovari();

                    if (tovar != null)
                        newTovar = db.Tovaris.Find(tovar.Article);

                    string staroePhoto = photo;

                    if (photoPut != "")
                    {
                        Directory.CreateDirectory(papka);

                        photo = Guid.NewGuid().ToString() + Path.GetExtension(photoPut);

                        File.Copy(photoPut, Path.Combine(papka, photo));
                    }

                    newTovar.Article = ArticleBox.Text;
                    newTovar.Name = NameBox.Text;
                    newTovar.Price = price;
                    newTovar.Count = count;
                    newTovar.Skidka = skidka;
                    newTovar.Description = DescriptionBox.Text;
                    newTovar.Photo = photo;
                    newTovar.CategoryId = categoryList[CategoryBox.SelectedIndex].Id;
                    newTovar.PostavshikId = postList[PostBox.SelectedIndex].Id;
                    newTovar.ProizvoditelId = proizvList[ProizvBox.SelectedIndex].Id;
                    newTovar.EdIzmId = edList[EdBox.SelectedIndex].Id;

                    if (tovar == null)
                        db.Tovaris.Add(newTovar);

                    db.SaveChanges();

                    if (photoPut != "" && staroePhoto != "picture.png")
                    {
                        if (!db.Tovaris.Any(a => a.Photo == staroePhoto))
                        {
                            if (File.Exists(Path.Combine(papka, staroePhoto)))
                                File.Delete(Path.Combine(papka, staroePhoto));
                        }
                    }

                    Close();
                }
            }
        }

        private void Chislo(object sender, System.Windows.Input.TextCompositionEventArgs e)
        {
            e.Handled = !char.IsDigit(e.Text[0]);
        }

        private void CenaChislo(object sender, System.Windows.Input.TextCompositionEventArgs e)
        {
            e.Handled = !char.IsDigit(e.Text[0]) && e.Text != ",";
        }

        private void Nazad(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}
