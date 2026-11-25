class Product {
  final String name;
  final double cost;

  const Product({required this.name, required this.cost});

  @override
  String toString() => '$name (\$${cost.toStringAsFixed(2)})';
}

Future<List<Product>> fetchProducts() async {
  await Future<void>.delayed(const Duration(milliseconds: 500));
  return const [
    Product(name: 'Mechanical Keyboard', cost: 65.0),
    Product(name: 'USB-C Hub', cost: 28.0),
    Product(name: 'Desk Lamp', cost: 22.0),
  ];
}

Future<void> main() async {
  final items = await fetchProducts();
  for (final item in items) {
    print(item);
  }
}
