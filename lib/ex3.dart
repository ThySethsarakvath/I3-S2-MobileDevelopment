import 'dart:async';

Future<List<int>> fetchGrades() async {
  await Future.delayed(const Duration(seconds: 2));
  return [85, 92, 78, 95, 88];
}

void main() async {
  try {
    List<int> grades = await fetchGrades();
    double average = grades.reduce((a, b) => a + b) / grades.length;

    print('Grades: $grades');
    print('Average grade: $average');
  } catch (e) {
    print('Error fetching grades: $e');
  }
}
