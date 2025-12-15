class Box<T> {
  // <T> = Tür parametresi
  T value;

  Box(this.value);

  void show() {
    print("Değer: $value");
  }
}
// Birden fazla Generic tür kullanılabilir.
class Pair<K, V> {
  K key;
  V value;

  Pair(this.key, this.value);

  void show() => print("Key: $key, Value: $value");
}

// Sadece belirli türlerin kullanılmasını için
class NumberBox<T extends num> {
  T value;

  NumberBox(this.value);

  void doubleValue() {
    print(value * 2);
  }
}

void main() {
  // Box<int> → T yerine int geçer
  var intBox = Box<int>(100);
  intBox.show(); // Değer: 100

  // Box<String> → T yerine String geçer
  var stringBox = Box<String>("Merhaba");
  stringBox.show(); // Değer: Merhaba

  // Birden fazla Generic tür kullanılabilir.
  var p = Pair<String, int>("Yaş", 27);
  p.show(); // Key: Yaş, Value: 27


  // var nb3 = NumberBox<String>("aa"); // ❌ Error (String num değil)
  var nb = NumberBox<int>(10);
  nb.doubleValue(); // 20

  var nb2 = NumberBox<double>(5.5);
  nb2.doubleValue(); // 11.0
}
