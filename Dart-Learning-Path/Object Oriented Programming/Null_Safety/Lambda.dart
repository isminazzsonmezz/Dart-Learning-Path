void main(List<String> args) {
  var func = (int a, int b) {
    int toplam = a + b;
    print("Toplam: $toplam");
  }(20,30);

  func(4,6);

  var math = (int number) => number * 2;

  var math1 = (int number) {
    return number * 2;
  };
  
  // bu iki fonksiyon da aynı işlemi yapar. 
  // Sadece tanımlama şekillleri farklıdır.
  math(4);
  math1(4);
}