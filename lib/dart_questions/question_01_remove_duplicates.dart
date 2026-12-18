void main() {
  // Step 1: Create original list
  List<int> numbers = [1, 2, 3, 2, 4, 1, 5];

  // Step 2: Create an empty list
  List<int> result = [];

  // Step 3: Loop through every number
  for (int number in numbers) {
    // Step 4: Check whether number already exists
    if (!result.contains(number)) {
      // Step 5: Add only unique numbers
      result.add(number);
    }
  }

  //Using Set
  // final result = numbers.toSet().toList();

  // Step 6: Print the output
  print("Original List: $numbers");
  print("Unique List: $result");
}
