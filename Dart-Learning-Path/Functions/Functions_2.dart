void main(List<String> args) {
  
  sayHello("Ali", 25);

  printUser("Ali");
  printUser("Ali", "Ankara");

  userInfo(name: "Ali", age: 25);
  userInfo(age: 30);

  register(username: "naz", password: "123");

  greet();
  greet(name: "Naz");

  f(); // çağırma

  var calc = add;
  print(calc(5, 3));

  doSomething(() {
    print("Running...");
  });

  print("Büyük olan sayı: ${findMaxNumber(6,8)}");
}

// Positional Parameters (sıraya göre parametre)
// Burada sıranın önemi var.
void sayHello(String name, int age) {
  print("Hello $name, age: $age");
}



// Optional positional params (isteğe bağlı)
// [] ile tanımlanır
void printUser(String name, [String? city = "***"]) {
  print("name: $name, city: $city");
}


// Optional NAMED params (ismiyle çağırılır)
// {} ile tanımlanır
// Argüman sırası önemli değildir.
void userInfo({String? name, int? age}) {
  print("$name - $age");
}



// Required Named Parameters
// Mutlaka verilmek zorunda.
void register({required String username, required String password}) {
  print("Register OK");
}



// Default value (varsayılan)
void greet({String name = "Guest"}) {
  print("Hi $name");
}


// Anonymous Function (ismi yok)
var f = () {
  print("Hello");
};


// Function as variable
int add(int a, int b) => a + b;


// Higher Order Functions
// Fonksiyon parametre olarak başka fonksiyon alabilir 👇
void doSomething(Function callback) {
  callback();
}


// Arrow functions
int multiply(int x, int y) => x * y;
int findMaxNumber(int x, int y) => (x < y) ? y : x;
