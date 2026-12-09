using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Windows;
using System.Windows.Controls;

namespace _423_Marketplace_Zhalyuk.Pages
{
    public partial class StorePage : Page
    {
        private List<Product> _allProducts = new List<Product>();
        private readonly Dictionary<int, int> _cart = new Dictionary<int, int>();
        private string _selectedCategory = "Все товары";

        public StorePage()
        {
            InitializeComponent();
            LoadProducts();
            LoadCategories();
        }

        private void LoadProducts()
        {
            try
            {
                using (var db = new DB_Marketplace_ZhalyukPolinaEntities1())
                    _allProducts = db.Product.Include(p => p.Category)
                        .Where(p => p.Quantity > 0).OrderBy(p => p.Name).ToList();
                ApplyFilters();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось загрузить каталог. Проверь подключение к SQL Server.\n\n" + ex.Message,
                    "Ошибка подключения", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void LoadCategories()
        {
            var names = new List<string> { "Все товары" };
            names.AddRange(_allProducts.Where(p => p.Category != null).Select(p => p.Category.Name).Distinct().OrderBy(x => x));
            CategoryPanel.Children.Clear();
            foreach (string name in names)
            {
                var button = new Button { Content = name, MinWidth = 105, Height = 34, Margin = new Thickness(0,0,8,8),
                    Padding = new Thickness(13,4,13,4), Tag = name,
                    Background = name == _selectedCategory ? System.Windows.Media.Brushes.PaleVioletRed :
                        (System.Windows.Media.Brush)Application.Current.Resources["SoftPinkBrush"],
                    Foreground = name == _selectedCategory ? System.Windows.Media.Brushes.White :
                        (System.Windows.Media.Brush)Application.Current.Resources["ForegroundBrush"] };
                button.Click += CategoryButton_Click;
                CategoryPanel.Children.Add(button);
            }
        }

        private void CategoryButton_Click(object sender, RoutedEventArgs e)
        {
            _selectedCategory = (string)((Button)sender).Tag;
            LoadCategories();
            ApplyFilters();
        }

        private void SearchBox_TextChanged(object sender, TextChangedEventArgs e) { ApplyFilters(); }

        private void ApplyFilters()
        {
            IEnumerable<Product> query = _allProducts;
            if (_selectedCategory != "Все товары")
                query = query.Where(p => p.Category != null && p.Category.Name == _selectedCategory);
            string search = SearchBox == null ? "" : SearchBox.Text.Trim().ToLowerInvariant();
            if (!string.IsNullOrWhiteSpace(search))
                query = query.Where(p => (p.Name ?? "").ToLowerInvariant().Contains(search) ||
                                         (p.Description ?? "").ToLowerInvariant().Contains(search));
            var result = query.ToList();
            ProductsItems.ItemsSource = result;
            ResultCountText.Text = "Найдено товаров: " + result.Count;
            EmptyText.Visibility = result.Count == 0 ? Visibility.Visible : Visibility.Collapsed;
        }

        private void AddToCart_Click(object sender, RoutedEventArgs e)
        {
            var product = ((Button)sender).Tag as Product;
            if (product == null) return;
            int count;
            _cart.TryGetValue(product.ID, out count);
            if (count >= product.Quantity)
            {
                MessageBox.Show("Больше товаров нет в наличии.", "Корзина", MessageBoxButton.OK, MessageBoxImage.Information);
                return;
            }
            _cart[product.ID] = count + 1;
            MessageBox.Show("Товар добавлен в корзину 💗", "Pink Dream Market", MessageBoxButton.OK, MessageBoxImage.Information);
        }

        private void CartButton_Click(object sender, RoutedEventArgs e)
        {
            if (_cart.Count == 0)
            {
                MessageBox.Show("Корзина пока пуста. Добавь понравившиеся товары!", "Корзина", MessageBoxButton.OK, MessageBoxImage.Information);
                return;
            }
            var lines = new List<string>();
            decimal total = 0;
            foreach (var item in _cart)
            {
                var product = _allProducts.FirstOrDefault(p => p.ID == item.Key);
                if (product == null) continue;
                decimal sum = product.Price * item.Value;
                total += sum;
                lines.Add(product.Name + " × " + item.Value + " — " + sum.ToString("N2") + " ₽");
            }
            MessageBox.Show(string.Join(Environment.NewLine, lines) + Environment.NewLine + Environment.NewLine +
                "Итого: " + total.ToString("N2") + " ₽", "Твоя корзина",
                MessageBoxButton.OK, MessageBoxImage.Information);
        }
    }
}