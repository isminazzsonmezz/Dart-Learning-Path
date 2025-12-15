/*
- Abstract method, gövdesi (body) olmayan, yalnızca tanımı yapılmış; 
ancak nasıl çalışacağı alt sınıflar tarafından belirlenmesi gereken metottur.
Kısacası:
➡️ Ne yapılacağını söyler,
➡️ Nasıl yapılacağını söylemez.
Sadece imza (signature) vardır, gövde yoktur.

🟦 Abstract Method Sadece Abstract Class İçinde Olur
Dart’ta abstract method tanımlamak için önce sınıfı abstract yapmak gerekir.


🟩 Abstract Method Neden Kullanılır?
✔ Alt sınıflara zorunlu davranış tanımlatmak
✔ Bir şablon oluşturmak
✔ “Bu sınıftan türeyen herkes şu metodu uygulamalı” demek
✔ Polimorfizmin temelini oluşturmak

🛑 Not: Abstract Class’tan Nesne Üretilemez
var a = Animal(); // ❌ HATA
🟢 Ama referans olarak kullanılabilir (polimorfizm):
Animal a = Dog(); // ✔
*/
void main(List<String> args) {
  // ➡ Bu sayede tüm hayvanların sound() metodu olmak zorunda.
  // ➡ Her alt sınıf kendi davranışını yazar → overriding.
  Animal dog = Dog();
  dog.sound(); // Hav hav!

  Animal cat = Cat();
  cat.sound(); // Miyav miyav!
}

abstract class Animal {
  void sound(); // abstract method (gövdesiz), { } yok.
}

class Dog extends Animal {
  @override
  void sound() {
    print("Hav hav!");
  }
}

class Cat extends Animal {
  @override
  void sound() {
    print("Miyav miyav!");
  }
}

