Map<String, int> classifyScores(List<int> scores) {
  final gradeCounts = {
    'A': 0,
    'B': 0,
    'C': 0,
    'D': 0,
    'F': 0,
  };

  for (var score in scores) {
    final grade = switch (score) {
      >= 90 => 'A',
      >= 80 => 'B',
      >= 70 => 'C',
      >= 60 => 'D',
      _=> 'F',
    };
    gradeCounts[grade] = gradeCounts[grade]! + 1;
  }
  return gradeCounts;
}

void main() {
  final scores = [95, 85, 76, 65, 54, 89, 92];
  final result = classifyScores(scores);
  print(result);
}