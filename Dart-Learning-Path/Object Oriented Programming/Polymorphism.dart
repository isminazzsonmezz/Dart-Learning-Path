/*
Polimorfizm (Polymorphism) Nedir?
- Polimorfizm, aynı türden (örneğin Animal) nesnelerin, 
farklı şekillerde davranabilmesine denir.
- Yani üst sınıf referansı, alt sınıf nesnesini tutabilir 
ve alt sınıfa göre davranır.



“is” Anahtar Kelimesi Nedir?
- is operatörü, bir nesnenin hangi sınıftan olduğunu kontrol etmek için kullanılır.
- x is Dog → x bir Dog nesnesi mi?
- x is Animal → x Animal sınıfını miras alıyor mu?
*/

void main() {
  List<Animal> animals = [Dog(), Cat(), Dog(), Animal()];

  for (var a in animals) {
    a.sound();   // Her sınıf kendi sesini çıkarıyor
    handleAnimal(a);
  }
}

// Aynı sound() methodu, farklı sınıflarda farklı davranış gösteriyor.
// Bu tam olarak polimorfizmdir.
class Animal {
  void sound() => print("An animal is making a noise.");
}

class Dog extends Animal {
  @override
  void sound() => print("Hav hav!");
}

class Cat extends Animal {
  @override
  void sound() => print("Miyav miyav!");
}

void handleAnimal(Animal animal) {
  if (animal is Dog) {
    print("Bu bir köpektir.");
    animal.sound(); // Hav hav!
  } else if (animal is Cat) {
    print("Bu bir kedidir.");
    animal.sound(); // Miyav miyav!
  } else {
    print("Bilinmeyen hayvan.");
  }
}