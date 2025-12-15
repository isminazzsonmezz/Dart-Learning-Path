/*
Kalıtım (Inheritance) Nedir?
- Kalıtım, bir sınıfın başka bir sınıfın özelliklerini 
ve metotlarını miras almasıdır.
- Miras veren: Parent / Super Class
- Miras alan: Child / Sub Class
- Dart’ta extends anahtar kelimesi ile yapılır.


Method Overriding Nedir?
- Child class, parent class’tan gelen bir 
methodun davranışını değiştiriyorsa buna 
method overriding denir.
- Dart’ta @override etiketi kullanılır.
*/

void main(List<String> args) {

  var dog = Dog();
  dog.eat();   // Animal'dan miras
  dog.sound();

  var cat = Cat();
  cat.eat();
  cat.sound();

  var elephant = Elephant();
  elephant.sound();
  elephant.eat();
}


class Animal {
  void eat() {
    print("The animal is eating.");
  }

  void sound() {
    print("Hayvan ses çıkarıyor");
  }
}

class Dog extends Animal {

  @override
  void sound() {
    _barking();
  }
  void _barking() {
    print("Hav hav!");
  }
}

class Cat extends Animal {

  @override
  void sound() {
    _mewing();
  }
  void _mewing() {
    print("Miyav miyav!");
  }
}

class Elephant extends Animal {
  @override
  void eat() {
    print("Elephants eat leaves, shoots, fruits, tree bark and roots.");
  }

}
