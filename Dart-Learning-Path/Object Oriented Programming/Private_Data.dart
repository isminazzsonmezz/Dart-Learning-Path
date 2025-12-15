void main(List<String> args) {

  var account = BankAccount();

  account.setbalance = 100; // setter
  print(account.getBalance()); // getter

  account.deposit(125.6);
  
}

class BankAccount {
  /*
  📌 Private neden kullanılır?
  ✔ veri koruma
  ✔ yanlış kullanımı engelleme
  ✔ güvenlik
  ✔ veri doğrulama (validation)
  */
  // sadece aynı dosya içinde erişilebilir
  double _balance = 0;   // private

  void deposit(double amount){
    _balance += amount;
    print(_balance);
  }

  // Private değişkeni okumak için yöntemdir.
  // double get balance => _balance;
  double getBalance(){
    return _balance;
  }

  // Private değişkeni değiştirmek için kullanılır.
  set setbalance(double value) {
  _balance = value;
  }
}
