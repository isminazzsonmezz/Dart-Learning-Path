void main(List<String> args) {
  int age = 27;
  print("Your age: " + age.toString()); // int’i string’e çevirip yazmak
  print("Your age: $age"); // ✅ String interpolation (en çok kullanılan yöntem) 
  print('Your age: $age'); // Tek tırnak veya çift tırnak fark etmez


  /*
    🔹 $variable → tek değişken için
    🔹 ${expression} → işlem, fonksiyon, hesaplama varsa
   */

  double height = 1.82;
  double price = 19.99;
  print("Result: ${height * price}");  

  /*  
    num Dart’ta hem int hem double değerleri saklayabilen 
    temel bir sayı tipi olarak kullanılır.
    num
    ├── int
    └── double
  */

  num value;

  value = 10;       // int
  print(value);

  value = 8.75;     // double
  print(value);

  num x = 10.5;
  print(x.round());
  print(x.floor());
  print(x.ceil());


  // var (tipi atanan değere göre belirler)
  /*
    - var sonradan tip değiştiremez!
    var x = 10;
    x = "Hello"; // ❌ HATA
  */
  var username = "Ali";
  var year = 2025;

  print(username + " - $year");
}