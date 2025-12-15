import 'dart:io';

void main() {

  /*
    - Terminal (console) uygulamasında stdin ile yapılır.

    ❗❗ Dikkat
    - Konsolda çalışır
    - Mobil uygulamada böyle input alınmaz 
    - (Flutter’da TextField kullanılır)
   */
  print("Adınızı girin: ");
  String? name = stdin.readLineSync();

  print("Hoşgeldin, $name");

  //Int

  print("Yaşınızı girin: ");
  int age = int.parse(stdin.readLineSync()!);

  print("Yaş: $age");

  //Double

  print("Boy girin: ");
  double h = double.parse(stdin.readLineSync()!);

  print("Boyunuz: $h");

}
