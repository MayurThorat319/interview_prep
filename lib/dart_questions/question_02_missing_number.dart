void main() {
  List<int> numbers = [1, 2, 3, 5, 6];

  int n = numbers.length + 1;

  int expectedSum = n * (n + 1) ~/ 2;

  int actualSum = numbers.fold(0, (sum, number) => sum + number);

  print(expectedSum - actualSum);
}
