/*
1. Asenkron (Asynchronous) Programlama Nedir?
- Asenkron, programın bir işlemi beklerken diğer işlemleri durdurmamasıdır.
- Yani zaman alan işlemler (internet, dosya okuma, bekleme) beklenirken program donmaz.

2. Future Nedir?
- Future, gelecekte tamamlanacak bir işlemi temsil eder.
- “Bu işlem hemen bitmez, ileride bitecek.”
- Örneğin:
* internetten veri çekme
* database işlemleri
* 3 saniye bekleme

// Bu fonksiyon hemen sonuç vermez → 2 saniye sonra döner.
Future<String> getData() {
  return Future.delayed(Duration(seconds: 2), () {
    return "Veri yüklendi";
  });
}

3. async – await Nedir?
- async: fonksiyonun asenkron olduğunu söyler
- await: Future’ın tamamlanmasını bekler

- Örneğin:
Future<void> main() async {
  print("Veri bekleniyor...");
  
  String data = await getData(); // Future beklenir
  
  print(data); // Future bittiğinde çalışır
}

*/

Future<String> slowOperation() {
  return Future.delayed(Duration(seconds: 3), () {
    return "The 3-second process has been completed.";
  });
}

Future<String> getData() {
  return Future.delayed(Duration(seconds: 2), () {
    throw Exception("Sunucu hatası");
  });
}

Future<void> loadUser() async {
  print("Kullanıcı yükleniyor...");
  await Future.delayed(Duration(seconds: 1));
}

Future<void> loadPosts() async {
  print("Gönderiler yükleniyor...");
  await Future.delayed(Duration(seconds: 2));
}

Future<void> main() async {
  print("The process is starting...");

  var result = await slowOperation();

  print(result);
  print("The process finished.");

  // try – catch ile Future hata yakalama
  try {
    var result = await getData();
    print(result);
  } catch (e) {
    print("Hata yakalandı: $e");
  }

  // Çoklu Future Bekleme (await ile)
  await loadUser();
  await loadPosts();
  print("Her şey yüklendi.");
}





