/*
- Dart’ta try – catch – on – finally blokları hataları (exceptions) güvenli 
şekilde yakalamak ve yönetmek için kullanılır.

🟦 1. try – catch nedir?
- try içinde hata oluşturabilecek kod yazılır.
- catch hatayı yakalar ve çalışır.


🟦 2. finally bloğu nedir?
- Hata olsa da olmasa da her zaman çalışır.
Genelde:
✔ Dosya kapatma
✔ Bağlantı sonlandırma
✔ Kaynak temizleme
işlerinde kullanılır.

*/

void main() {
  try {
    int result = 10 ~/ 0; // HATA: sıfıra bölme
    print(result);
  } catch (e) {
    print("Hata oluştu: $e");
  }

// catch(e, stackTrace) ile hata izi yakalama
// Hata bilgisi + nerede olduğunu gösterir.
  try {
    var list = [1, 2];
    print(list[5]); // index hatası
  } catch (e, stack) {
    print("Hata: $e");
    print("Stack Trace: $stack");
  }

// on Exception türüyle yakalama
// Belirli hata türünü yakalamak için kullanılır.
// 📌 on → belirli hata türlerini hedefler
// 📌 catch → tüm hataları yakalar
  try {
    int result1 = int.parse("abc"); // FormatException
  } on FormatException {
    print("Format hatası!");
  } catch (e) {
    print("Genel hata: $e");
  }


  try {
    int number = 10 ~/ 0;
  } catch (e) {
    print("Hata oluştu: $e");
  } finally {
    print("Bu blok her zaman çalışır!");
  }
}
