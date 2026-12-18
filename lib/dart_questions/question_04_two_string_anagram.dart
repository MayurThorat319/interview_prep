bool isAnagram(String first, String second) {
  final a = first.toLowerCase().split('')..sort();
  final b = second.toLowerCase().split('')..sort();

  return a.join() == b.join();
}

void main() {
  print(isAnagram('listen', 'silent'));
}
