void main(List<String> args) {
  //if-else
  int age = 18;

  if(age >= 18){
    print("Reşit");
  } else {
    print("Reşit değil");
  }

  //else if
  int score = 75;

  if(score >= 90){
    print("A");
  } else if(score >= 70){
    print("B");
  } else {
    print("C");
  }

  //Ternary operator (tek satır if)
  int yourAge = 20;
  String result = yourAge >= 18 ? "Adult" : "Child";

  print(result);

  /*
    - AND : &&
    - OR : ||
    - NOT : !
  
   */
  int age2 = 20;
  String country = "TR";

  if(age2 > 18 && country == "TR"){
    print("OK");
}

}