void main(List<String> args) {
  /*
  Dart’ta fonksiyon (function), belli bir işi yapan ve 
  gerektiğinde tekrar kullanılan kod parçalarıdır.
   */

  sayHello();
  greet("Naz");
  print(add(5, 3)); // 8

  info();          // Welcome Guest
  info(name: "Ali"); 

  show(name: "Ali");

  multiply(12, 34);

}

void sayHello() {
  print("Hello!");
}

// Parametre alan fonksiyon
void greet(String name) {
  print("Hello $name");
}

//Değer döndüren fonksiyon (return)
int add(int a, int b) {
  return a + b;
}

// Arrow function (kısa fonksiyon yazımı)
int multiply(int x, int y) => x * y;

//Varsayılan Parametreli Fonk.
void info({String name = "Guest"}) {
  print("Welcome $name");
}

//Zorunlu Parametreli Fonk.
void show({required String name}) {
  print("Hello $name");
}

// Fonk. Tipi önemli !!
String getCity() {
  return "Istanbul";
}








