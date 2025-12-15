void main(List<String> args) {
  
  Car car = Car(2025, "BMW", 2000000);   // nesne
  car.showInfo();  // çağırma

  var carJson = Car.fromJson({
  "model":"Mercedes",
  "price":300000
  });

  print(carJson.toString());

}

class Car{
    int? years;
    String? model;
    int? price;

    // Constructor → nesne üretilirken çalışan özel fonksiyon
    //Car(this.years, this.marka);   // Bu şekilde de kullanılabilir.
    Car(int years, String model, int price) {
        print("Constructor çalıştı.");
        this.years = years;
        this.model = model;
        this.price = price;
    }

    /*
     - Dart’ta isimlendirilmiş constructor (named constructor), 
     bir sınıftan nesne üretirken farklı ihtiyaca göre farklı 
     kurucular tanımlayabilmeni sağlayan özel constructor türüdür.
     - Yani bir class içinde birden fazla constructor tanımlamak 
     istersen isimlendirilmiş constructor kullanırsın.
    */
    Car.fromJson(Map json){
        this.model = json["model"];
        this.price = json["price"];
        this.years = 2024; // Varsayılan olaral verdik..
    }

    void showInfo() {
        print("The price of the car that modal $model and year $years is $price TL");
    }

    @override
    String toString(){
        return "Car model: $model, Price: $price";
    }
}