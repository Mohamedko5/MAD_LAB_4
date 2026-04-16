void main() {
  List<String> fruits = ['Apple', 'Banana', 'Orange'];

  Set<int> uniqueNumbers = {1, 3, 5};

  Map<String, int> studentScores = {'Alice': 88, 'Bob': 75, 'Charlie': 90};

  print('Fruits: $fruits');
  print('Unique Numbers: $uniqueNumbers');
  print('Student Scores: $studentScores');

  studentScores.forEach((name, score) {
    print('$name scored $score.');
  });
}
