void main() {
  String value = 'swiss';

  Map<String, int> frequency = {};

  for (final char in value.split('')) {
    frequency[char] = (frequency[char] ?? 0) + 1;
  }

  for (final char in value.split('')) {
    if (frequency[char] == 1) {
      print(char);
      return;
    }
  }

  print('No unique character');
}
