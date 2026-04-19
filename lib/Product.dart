class Product {
  final String name;
  final double price;

  const Product({
    required this.name,
    required this.price,
  });
}

const List<Product> availableProducts = [
  Product(name: 'Headphones', price: 149.97),
  Product(name: 'Keyboard', price: 319.96),
  Product(name: 'Mouse', price: 29.99),
  Product(name: 'Monitor', price: 399.98),
];