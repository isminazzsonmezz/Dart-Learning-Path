void main() {
  String? name = null;

  // ?? operatörü
  print(name ?? "Bilinmeyen kişi");

  // ??= operatörü
  int? age;
  age ??= 20;
  print("Yaş: $age");

  // ?. operatörü
  User? user;
  user?.login();

  // ! operatörü
  String? text = "Merhaba";
  print(text!); // null ise patlar
}

class User {
  void login() => print("User logged in!");
}
