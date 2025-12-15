void main(List<String> args) async {
  print("The data is loading from DB.");

/*
  // Burada bu şekilde tanımlamak sekron çalışma gibi olur.
  // altında yer alan işlemler bu listenin gelmesini bekler.
  var usersList = await getUsersList();
  print(usersList);

*/
  getUsers();

  print("Other process..");
  print("The process finished.");
}

void getUsers() async{
  try {
    var usersList = await getUsersList();
    print(usersList);
  } catch(e) {
    print(e);
  }

}

Future<List<String>> getUsersList() {
  return Future.delayed(Duration(seconds: 5), (){
    return ["Naz", "Ali", "Ayşe", "Ahmet", "Hasan"];
  });
}