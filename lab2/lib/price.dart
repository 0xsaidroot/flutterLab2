double price({
  required double base,
  double discount = 0.0,
  double taxRate = 0.1925,
}) {
  final discounted = base * (1 - discount);
  return discounted * (1 + taxRate);
}

void main() {
  print(price(base: 100));
  print(price(base: 100, discount: 0.2, taxRate: 0.1));
}
