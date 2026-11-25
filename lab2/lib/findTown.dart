String? findTown(String postalCode) {
  const towns = {'23701': 'Yaounde', '23702': 'Douala'};
  return towns[postalCode];
}

void main() {
  final found = findTown('23701');
  final missing = findTown('99999');

  print(found ?? 'Unknown town');
  print(missing ?? 'Unknown town');
}
