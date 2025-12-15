/*

- Dart’ta interface, bir sınıfın nasıl davranması gerektiğini belirleyen bir sözleşme 
(contract) gibidir.
- Interface’ler sınıflara zorunlu metotlar ve özellikler tanımlatmak için kullanılır.
- Dart'ta Java’daki gibi özel bir interface anahtar kelimesi yoktur.
👉 Her class otomatik olarak bir interface’tir.
👉 Yani diğer sınıflar tarafından implements edilerek kullanılabilir.

🟦 Interface Nedir? (Kısa Tanım)
➡ Bir sınıfın hangi metotları mutlaka içermesi gerektiğini söyleyen yapıdır.
➡ İçinde gövdesiz (abstract) metotlar bulunur.
➡ Interface’i kullanan sınıf bu metotların hepsini override etmek zorundadır.


🛑 Önemli Not
implements ile bağlandığında:
Sınıftaki tüm metotlar abstract muamelesi görür.
Gövdeleri sayılmaz → tamamen yeniden yazılmak zorundadır.

Bu yüzden Dart diyor ki:
➡ “Gövdesiz metod var ama class abstract değil.”
➡ “Bu yüzden abstract olarak işaretlemen gerekiyor.”
*/

abstract class Fly {
  void fly();
}

abstract class Swim {
  void swim();
}

// ➡ Dart’ta çoklu kalıtım yoktur, ama
// ➡ çoklu interface desteği vardır.
class Duck implements Fly, Swim {
  @override
  void fly() => print("Duck is flying");

  @override
  void swim() => print("Duck is swimming");
}

