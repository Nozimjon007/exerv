




class Car {
    String make;
    String model;
    int year;

Car(this.make , this.model, this.year);
void displayInfo(){
    print('Car Information: $year $make $model');
   }
}

class Book{
    String title;
    String author;
    int numberOfPages;
    
    Book(this.title, this.author, this.numberOfPages);
    void bookInfo(){
        print('Book information: $title $author $numberOfPages');
    }
}
class Student {
  String name;
  int age;
  List<double> grades;

  Student(this.name, this.age, this.grades);

  double calculateAverageGrade() {
    if (grades.isEmpty) {
      return 0.0; 
    }
    double sum = grades.reduce((a, b) => a + b);
    return sum / grades.length;
  }
}
class BankAccount {
  String accountNumber;
  String accountHolderName;
  double balance;

  BankAccount(this.accountNumber, this.accountHolderName, this.balance);

  void deposit(double amount) {
    if (amount > 0) {
      balance += amount;
      print('Deposited \$${amount.toStringAsFixed(2)}. New balance: \$${balance.toStringAsFixed(2)}');
    } else {
      print('Deposit amount must be positive.');
    }
  }

  void withdraw(double amount) {
    if (amount <= 0) {
      print('Withdrawal amount must be positive.');
    } else if (amount > balance) {
      print('Error: Insufficient balance. Current balance: \$${balance.toStringAsFixed(2)}');
    } else {
      balance -= amount;
      print('Withdrew \$${amount.toStringAsFixed(2)}. New balance: \$${balance.toStringAsFixed(2)}');
    }
  }
}
class Rectangle {
  double width;
  double height;

  Rectangle(this.width, this.height);

  double get area => width * height;

  double get perimeter => 2 * (width + height);
}



void main() {
    //task1.1
var myCar= Car('Toyota' , 'Corolla', 2022);

myCar.displayInfo();
 //task 1.2
 var myBook=Book('40 Laws ' , 'Vladimir Putin', 2045);
 myBook.bookInfo();
 //task 1.3
 Student student=Student('Nozimjon', 19, [80.5,90.5,70.5]);
  print('Average grade for ${student.name}: ${student.calculateAverageGrade()}');
//task 1.4

BankAccount account = BankAccount('1234567890', 'Nozimjon', 100.0);

  print('--- Initial Account State ---');
  print('Account Holder: ${account.accountHolderName}');
  print('Account Number: ${account.accountNumber}');
  print('Balance: \$${account.balance.toStringAsFixed(2)}\n');

  print('--- Testing Deposits ---');
  account.deposit(50.0);   
  account.deposit(-20.0);  

  print('\n--- Testing Withdrawals ---');
  account.withdraw(30.0);  
  account.withdraw(200.0); 
  account.withdraw(-10.0); 
  
  //1.5
  
 Rectangle rect = Rectangle(5.0, 3.0);

  print('Width: ${rect.width}');
  print('Height: ${rect.height}');
  print('Area: ${rect.area}');
  print('Perimeter: ${rect.perimeter}');














}