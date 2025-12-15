void main(List<String> args) {
  // String (metin değerleri) - Stringlerde tırnak çift/tek olabilir.
  String name = "Ali";
  String city = "Istanbul";
  String country = 'Turkey';

  print(name + " - " + city + "/" + country);

  print(city.length);
  print(country.split("r"));
  print(name.toUpperCase());

  // bool (true / false)
  bool isActive = true;
  bool isLogged = false;

  print(!isActive);
  print(!isLogged);

  // dynamic (tipi sonradan değişebilen) - Her tür değeri alabilir (dikkatli kullanılmalı) !!!
  dynamic value = 10;
  value = "Hello";
  value = true;

  print(value);

  // final ve const (değeri değişmez)
  /*
    Final ile const farkı:
    - const derleme zamanı sabittir
    - final çalışma zamanında sabit olur
   */

  final semi_diameter = 6; // Runtime’da belli olur.
  const pi = 3.14; // Compile-time’da sabittir.

  print("circumference of the circle: ${2*semi_diameter*pi}");
}