import 'dart:math';

void main(List<String> args) {
  // Random sayılar ile List oluşturma
  // ✔ List.generate
  // ✔ nextInt(100) → 0 ile 99 arası
  Random random = Random();
  List<int> numbers = List.generate(100, (_) => random.nextInt(100)); // 0-99 arasında sayı üretir.
  print(numbers);

  List<int> numbers1 = List.generate(
    10,
    (_) => 5 + random.nextInt(16),  // (5 ile 20 arası)
  );
  print(numbers1);

  List<double> values = List.generate(
    5,
    (_) => random.nextDouble() * 10,  // 0-10 arası
  );
  print(values);

  // Döngü ile sayı ekleme
  List<int> list = [];

  for(int i=0; i<10; i++){
    list.add(random.nextInt(50));
  }
  print(list);


}
//Fonk. ile list oluşturma
List<int> createRandomList(){
  Random random = Random();
  List<int> numbers = List.generate(
    10,
    (_) => 5 + random.nextInt(16),  // (5 ile 20 arası)
  );
  return numbers;
}