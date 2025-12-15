void main(List<String> args) {
  print("The process is starting...");
  Future<String> result = futureDelayed();
  result.then((value){
    print(value);
  }).catchError((error) {
    print(error);
  }).whenComplete((){ // like final
    print("The data has been completed.");
  });
  print("The process is ongoing...");
  print("The process finished.");
}

Future<String> futureDelayed() {
  print("data is loading...");
  // sleep(Duration(seconds: 3));
  // Future.delayed(Duration(seconds:3))
  var myFuture = Future.delayed(Duration(seconds: 3), (){
    //print("After 3 second..");
    return ("After 3 second the data has been loaded.");
  });
  return myFuture;

}