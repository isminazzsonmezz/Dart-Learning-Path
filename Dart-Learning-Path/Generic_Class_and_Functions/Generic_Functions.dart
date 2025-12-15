// Generic fonksiyon, parametrenin türünü dinamik belirler.
T getFirst<T>(List<T> list) {
  return list.first;
}
// Flutter projelerinde sık kullanılan yapı:
class Repository<T> {
  List<T> items = [];

  void add(T item) => items.add(item);

  T getByIndex(int index) => items[index];
}

class ApiResponse<T> {
  T data;
  int status;

  ApiResponse(this.data, this.status);
}



void main() {
  print(getFirst<int>([1, 2, 3]));   // 1 
  print(getFirst<String>(["a", "b"])) ;  //a

  // Generic Fonksiyon + type inference (T otomatik algılama)
  var x = getFirst([3, 6, 9]);    // T = int
  var y = getFirst(["x", "y"]);   // T = String

  print(x); // 3
  print(y); // x


  // Generic Repository Örneği
  var userRepo = Repository<String>();
  userRepo.add("Naz");
  userRepo.add("Ahmet");

  print(userRepo.getByIndex(0)); // Naz

  var ageRepo = Repository<int>();
  ageRepo.add(27);
  print(ageRepo.getByIndex(0)); // 27


  // Generic Service - Model Örneği
  var userResponse = ApiResponse<String>("Kullanıcı oluşturuldu", 200);
  var numberResponse = ApiResponse<int>(12345, 200);

  print(userResponse.data);
  print(numberResponse.data);

}
