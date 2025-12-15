/*
Static, bir sınıfın herhangi bir nesnesine (instance’ına) bağlı olmayan; doğrudan sınıfa ait olan değişken ve metotları ifade eder.
Yani:
➡ static = sınıfa ait
➡ normal değişken/metot = nesneye (instance’a) ait

🟦 Static Nedir?
Bir değişkeni veya metodu static olarak tanımladığında:
Nesne oluşturmadan erişebilirsin.
Sınıf genelinde tek bir kopyası bulunur.
Tüm nesneler aynı static değişkeni paylaşır.

❌ Static Alanlara Nesne Üzerinden Erişilemez
var s = Student("Ali");
print(s.count); // ❌ HATA — static'e böyle erişilmez

*/
void main() {
  var s1 = Student("Ali");
  var s2 = Student("Ayşe");


  // Static değişken sınıf üzerinden çağrılır, nesne üzerinden değil.
  print(Student.count); // 2 (ortak sayaç)

  // Nesne oluşturmaya gerek yok
  // Class adıyla direkt çağırılır
  Student.studentCount();
}

class Student {
  static int count = 0; // tüm öğrencilere ortak

  String name;

  Student(this.name) {
    count++;
  }

  static void studentCount() {
    print("There are $count students");
  }
}
