List<int> twoSum(List<int> numbers, int target) {
  Map<int, int> seen = {};

  for (int i = 0; i < numbers.length; i++) {
    int complement = target - numbers[i];

    if (seen.containsKey(complement)) {
      return [seen[complement]!, i];
    }

    seen[numbers[i]] = i;
  }

  return [];
}

void main() {
  print(twoSum([2, 7, 11, 15], 9));
}
