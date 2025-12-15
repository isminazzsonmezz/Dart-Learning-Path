void process() {
  try {
    int x = 10 ~/ 0;
  } catch (e) {
    print("Loglandı: $e");
    rethrow; // yukarıya tekrar fırlat
  }
}

void main() {
  try {
    process();
  } catch (e) {
    print("Ana blokta tekrar yakalandı: $e");
  }
}
