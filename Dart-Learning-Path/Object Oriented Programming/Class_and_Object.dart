void main(List<String> args) {
  //instance
  Student student = Student();
  // var student = Student();

  student.studentNo = 1030516458;
  student.name = "Naz";
  student.surname = "Sönmez";
  student.graduate = true;

  student.study();


}

class Student{
  int studentNo = 0;
  String name = "";
  String surname = "";
  bool graduate = false;

  void study(){
    print("The student took the lesson.");
  }

}