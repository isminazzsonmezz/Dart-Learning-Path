void main(List<String> args) {
  
// List (Dizi - Array)

  List<String> names = ["Ali", "Ayşe", "Mehmet"];

  print(names);           // tüm liste
  print(names[0]);        // Ali
  names.add("Naz");       // Eleman ekleme

  // Sabit List tanımlama
  List<int> numbersList = List.filled(10, 0);
  numbersList[0] = 4;
  print(numbersList);

  // Dinamik List tanımlama

  List<int> dynamicList = List.filled(5, 0, growable: true);
  List<int> dynamicList1 = List.empty(growable: true);
  List<int> dynamicList2 = [];


  // Set (Tekil değerler – tekrar yok)
  // Aynı elemandan iki tane olamaz!!!
  // Liste ile farkı: 3 tekrar etse bile bir kez tutulur.
  Set<int> numbers = {1, 2, 3, 3};
  print(numbers);   // {1,2,3}


  /*
    Map (Key – Value)
    Anahtar–değer yapısıdır
    (Yani sözlük mantığı)
  */
  Map<String, String> user = {
    "name": "Ali",
    "city": "Ankara"
  };

  print(user["name"]); // Ali


  // List üzerinde gezinme
  for(var n in names){
    print(n);
  } 

  // Set üzerinde gezinme
  for(var x in numbers){
    print(x);
  }

  // Map üzerinde gezinme
  for(var entry in user.entries){
    print("${entry.key} = ${entry.value}");
  }

  /*
    ✔ Koleksiyonlara Eleman Ekleme
    - List
    list.add(10);
    - Set
    set.add(5);
    - Map
    map["age"] = 25;
   */

}

