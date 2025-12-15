void main(List<String> args) {
  int day = 6;

/*
🔹 Her case sonunda break gerekir
🔹 yoksa diğer case’e akar (“fall but”)
 */

  switch(day) {
    case 1:
      print("Monday");
      break;
    case 2:
      print("Tuesday");
      break;
    case 3:
      print("Wednesday");
      break;
    case 4:
      print("Thursday");
      break;
    case 5:
      print("Friday");
      break;
    case 6:
      print("Saturday");
      break;
    case 7:
      print("Sunday");
      break;
    default:
      print("Unknown");
  }
}