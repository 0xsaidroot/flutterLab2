void main() {
  final prices = [12.0, 45.5, 8.0, 30.0, 19.5];

  final totalWithFee = prices
      .where((p) => p >= 15.0)
      .map((p) => p * 1.10)
      .fold<double>(0.0, (sum, p) => sum + p);

  print('Filtered + 10% fee total: ${totalWithFee.toStringAsFixed(2)}');
}
