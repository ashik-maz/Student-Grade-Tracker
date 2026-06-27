class Subject {
  final String name;
  final double _mark;

  Subject({required this.name, required double mark}) : _mark = mark;

  /// Getter for the private _mark field
  double get mark => _mark;

  /// Getter for the grade based on the mark:
  /// A (>=80), B (>=65), C (>=50), or F (<50)
  String get grade {
    if (_mark >= 80.0) {
      return 'A';
    } else if (_mark >= 65.0) {
      return 'B';
    } else if (_mark >= 50.0) {
      return 'C';
    } else {
      return 'F';
    }
  }
}
