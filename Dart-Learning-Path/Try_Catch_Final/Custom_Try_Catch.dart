class AgeException implements Exception {
  final String message;
  AgeException(this.message);

  @override
  String toString() => "AgeException: $message";
}

void checkAge(int age) {
  if (age < 18) {
    throw AgeException("You must be at least 18 years old !!");
  }
}

void main() {
  try {
    checkAge(15);
  } catch (e) {
    print(e);
  }
}
