void main(List<String> args) {
  
  // 🚀 LIST ileri metodlar
  // addAll
  List<int> a = [1,2];
  a.addAll([3,4]);
  print(a);   // [1,2,3,4]

  // insert
  List numbers = [1,2,4];
  numbers.insert(2, 3);
  print(numbers);   // [1,2,3,4]
  // remove
  numbers.remove(2);
  // removeAt
  numbers.removeAt(0);
  // contains
  print(numbers.contains(3));   // true
  // sort
  var list = [3,1,2];
  list.sort();
  print(list); // [1,2,3]

  //  🚀 SET ileri metodlar
  // union
  var a1 = {1,2};
  var b = {2,3};
  print(a1.union(b)); // {1,2,3}
  //intersection
  print(a1.intersection(b)); // {2}
  //difference
  print(a1.difference(b)); // {1}


  // 🚀 MAP ileri metodlar
  Map<String, String> user = {
    "name": "Ali",
    "city": "Ankara"
  };
  // keys
  print(user.keys);
  // values
  print(user.values);
  // update
  Map user1 = {"name": "Ali", "age": 20};
  user1.update("age", (value) => value + 1);
  print(user1); // {"name": "Ali", "age": 21}

  // remove
  user.remove("age");
  // artık bilmediğin key varsa?
  user["city"] = "Ankara";


  // “where” (Filtreleme)
  // Listeyi filtreler:
  var nums = [1,2,3,4,5];
  var filtered = nums.where((n) => n > 2);
  print(filtered);  // (3,4,5)

  // “map”
  // Eleman üzerinde işlem yapar
  var nums1 = [1,2,3];
  var doubled = nums1.map((n) => n * 2);
  print(doubled);  // (2,4,6)

  // “forEach”
  nums.forEach((n) => print(n));
  // reduce (toplama vb.)
  var total = nums.reduce((a,b) => a + b);
  print(total);
  // fold (başlangıç değeri ile)
  var total1 = nums.fold(0, (a,b) => a + b);
  print(total1);

  // 📌 Koleksiyon yapıları kombo örnek
  List<Map<String,dynamic>> students = [
    {"name":"Ali", "age":20},
    {"name":"Ayşe", "age":22},
    {"name":"Mehmet", "age":25},
  ];

  // yaş >21 olanlar
  var result = students.where((s) => s["age"] > 21);
  print(result);

  // sadece isimler
  var names = students.map((s) => s["name"]);
  print(names);
 
}