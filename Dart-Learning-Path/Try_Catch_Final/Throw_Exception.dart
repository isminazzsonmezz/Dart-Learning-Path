class LoginException implements Exception {
  final String message;
  LoginException(this.message);

  @override
  String toString() => "LoginException: $message";
}

void login(String username, String password) {
  if (username.isEmpty || password.isEmpty) {
    throw LoginException("Kullanıcı adı veya şifre boş olamaz!");
  }
}

void main() {
  try {
    login("", "1234");
  } catch (e) {
    print(e);
  }
}













/*
// throw + try/catch birlikte kullanımı
void riskyOperation() {
  throw Exception("Kritik hata!");
}

void main() {
  try {
    riskyOperation();
  } catch (e) {
    print("Hata yakalandı: $e");
  }
}

*/



/*
// throw ile kontrollü hata oluşturma
void checkAge(int age) {
  if (age < 18) {
    throw Exception("Yaş 18'den küçük olamaz!");
  }
  print("Yaş uygun.");
}

void main() {
  checkAge(16);
}
*/
/*
// throw ile özel hata mesajı
void main() {
  throw "Bu bir String hatasıdır!";
}
*/