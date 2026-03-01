extension StringToInit on String {
  int toInit({int defaultValue = 0}) {
    return int.tryParse(this) ?? defaultValue;
  }
}
