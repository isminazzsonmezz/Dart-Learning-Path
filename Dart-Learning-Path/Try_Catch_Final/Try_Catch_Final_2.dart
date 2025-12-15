void main() {
  try {
    print("İşlem başlatılıyor...");

    int result = 20 ~/ 0;
    print("Sonuç: $result");

  } on IntegerDivisionByZeroException {
    print("Sıfıra bölme hatası!");

  } catch (e) {
    print("Bilinmeyen hata: $e");

  } finally {
    print("İşlem tamamlandı (hata olsa da olmasa da).");
  }
}
