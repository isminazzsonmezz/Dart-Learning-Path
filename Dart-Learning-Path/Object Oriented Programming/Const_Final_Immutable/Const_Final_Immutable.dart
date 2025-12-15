/*
import 'package:flutter/foundation.dart';

// 🔵 IMMUTABLE CLASS
@immutable
class Car {
  // final: Değişken sadece 1 kez değer alabilir
  final String model;
  final int price;

  // const constructor: nesne tamamen sabit olabilir
  const Car(this.model, this.price);

  @override
  String toString() => "Car(model: $model, price: $price)";
}

// 🔵 STATIK veri: uygulama boyunca tek kopya
class CarConfig {
  static const int maxSpeed = 220;        // const: compile-time sabit
  static final int year = DateTime.now().year; // final: runtime sabit
}

void main() {
  // const: Nesne tamamen değiştirilemez
  const car1 = Car("BMW", 200000);

  // final: Liste tek atama yapılır ama içeriği değişebilir
  final carList = [
    const Car("Audi", 180000),
    const Car("Mercedes", 250000),
  ];

  // carList = [];  // ❌ hata: final listeyi yeniden atayamazsın
  carList.add(const Car("Toyota", 150000)); // ✔️ içerik eklenebilir

  print("Car 1: $car1");
  print("Car List: $carList");

  print("Max Speed: ${CarConfig.maxSpeed}"); // const
  print("Current Year: ${CarConfig.year}");   // final
}
*/

void main(List<String> args) {
final int age = DateTime.now().year; // runtime’da belirlenir
// age = 30;  // ❌ Hata: final değiştirilemez

const pi = 3.14;
const names = ["Ali", "Veli"];
//Hatalı kullanım:
// const time = DateTime.now(); // Hata! runtime değeri const olamaz


final a = [1,2,3];  // liste değiştirilebilir
a.add(4);           // ✔️ izin var

const b = [1,2,3];  // tamamen sabit
// b.add(4);           // ❌ Hata!
}
