String checkNumber(int number) {
  return number > 0 ? 'Positive' : (number < 0 ? 'Negative' : 'Zero');
}

List<int> applyOperation(List<int> numbers, int Function(int) operation) {
  return numbers.map(operation).toList();
}

void main() {
  int number = 5;
  print('Number is ${checkNumber(number)}.');

  List<int> numbers = [1, 2, 3, 4, 5];
  List<int> doubled = applyOperation(numbers, (n) => n * 2);
  print('Doubled: $doubled');
}
