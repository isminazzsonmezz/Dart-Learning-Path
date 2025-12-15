void main(List<String> args) {
  /*
    - Artırma ve Azaltma Operatorleri;
    sayi1 = sayi1++; --> önce kullan sonra değişkeni 1 artır.
    sayi1 = ++sayi1; --> önce artır sonra değişkeni  kullan.
   */
  // for döngüsü
    for(int i = 0; i < 5; i++){
    print("i = $i");
  }

  //While döngüsü - 👉 Koşul doğru olduğu sürece döner
  int i = 0;

  while(i < 5){
    print(i);
    i++;
  }

  //Do-While - 👉 En az 1 kez çalışır (çünkü önce çalıştırır sonra kontrol eder)
  int k = 0;

  do {
    print(k);
    k++;
  } while(k < 5);

  //for-in (liste üzerinde gezinme) - Liste, array gibi koleksiyonlarda çok kullanılır 👇
  List names = ["Ali", "Ayşe", "Mehmet"];

  for(var name in names){
    print(name);
  }

  //forEach (liste fonksiyonu)
  List numbers = [1, 2, 3];

  numbers.forEach((n) => print(n));

  // ✨ break kullanımı - Döngüyü kırmak için:
  for(int i = 0; i < 10; i++){
    if(i == 5){
      break;
    }
    print(i);
  }

  // ✨ continue kullanımı - Bu iterasyonu atla, devam et:
  for(int i = 0; i < 5; i++){
    if(i == 2){
      continue;
    }
    print(i);
  }
}