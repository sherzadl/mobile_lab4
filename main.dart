//Classes
//Task 1.2
/*
class Book{
  String title;
  String author;
  int numberOfPages;
  
  Book(this.title, this.author, this.numberOfPages);
  
}
  void main() {
  var myBook = Book("2007", "Timur Bobur", 280);

  print("Book Title: ${myBook.title}");
  print("Author: ${myBook.author}");
  print("Number of Pages: ${myBook.numberOfPages}");
}

//Task 1.3
class Student{
  String name;
  int age;
  List<double> grades;
  
  Student(this.name, this.age, this.grades);
  
  double calculateAverageGrade(){
    if (grades.isEmpty)
      return 0.0;
    double sum=0.0;
    for (var grade in grades) {
      sum += grade;
    }
    return sum / grades.length;
  }
}
void main(){
  var student = Student("Timur", 20, [85.5, 60.0, 78.0, 92.5]);
  
  print("Student: ${student.name}\nAge: ${student.age}");
  print("Average Grade: ${student.calculateAverageGrade()}");
} 

//Task 1.4
class Rectangle{
  double width;
  double height;
  
  Rectangle(this.width, this.height);
  
  double area(){
    if (area==0.0)
      return 0.0;
    return width*height;
  }
  double perimeter(){
    return 2*(height+width);
  }
}
void main(){
  var myRectangle=Rectangle(2.5, 3.0);
  print("Area: ${myRectangle.area()}");
  print("Perimeter: ${myRectangle.perimeter()}");
}

//Enums
//Task 2.2
enum OrderStatus{
  pending,
  processing, 
  shipped,
  delivered,
  cancelled
}
void main(){
  OrderStatus status=OrderStatus.delivered;
  print("Current order status: $status");
}

//Task 2.3
enum TrafficLight{
  red,
  yellow,
  green
}
String Action(TrafficLight light){
  switch (light){
    case TrafficLight.red:
      return "Stop!";
    case TrafficLight.yellow:
      return "Caution!";
    case TrafficLight.green:
      return "Go!";
  }
}
void main(){
  print("Red: ${Action(TrafficLight.red)}");
  print("Yellow: ${Action(TrafficLight.yellow)}");
  print("Green: ${Action(TrafficLight.green)}");
}

//Task 2.4
enum UserRole{
  admin,
  editor,
  guest
}
class User{
  String name;
  UserRole role;
  User(this.name, this.role);

  bool hasEditPermission() {
    return role==UserRole.admin||role==UserRole.editor;
  }
}
void main(){
  var user1=User("Beka", UserRole.admin);
  var user2=User("Axmad", UserRole.editor);
  var user3=User("Chaplin", UserRole.guest);

  print("${user1.name} has edit permission: ${user1.hasEditPermission()}");
  print("${user2.name} has edit permission: ${user2.hasEditPermission()}");
  print("${user3.name} has edit permission: ${user3.hasEditPermission()}");
}

//Task 2.5
enum TrafficLight{
  red,
  yellow,
  green;

  int get durationInSeconds{
    switch (this) {
      case TrafficLight.red:
        return 30;
      case TrafficLight.yellow:
        return 5;
      case TrafficLight.green:
        return 45;
    }
  }
}
void main(){
  for (var light in TrafficLight.values) {
    print("${light.name.toUpperCase()} light duration: ${light.durationInSeconds} seconds");
  }
}

//Inheritance
//Task 3.2
//Base class
class Animal {
  void makeSound() {
    print("Some generic animal sound");
  }
}

class Dog extends Animal {
  @override
  void makeSound() {
    print("Woof!");
  }
}

class Cat extends Animal {
  @override
  void makeSound() {
    print("Meow!");
  }
}

void main() {
  var dog = Dog();
  var cat = Cat();

  dog.makeSound();
  cat.makeSound();
}

//Task 3.3
// Base class
class Shape {
  String color;

  Shape(this.color);
}

class Circle extends Shape {
  double radius;

  Circle(String color, this.radius) : super(color);
}

class Square extends Shape {
  double sideLength;

  Square(String color, this.sideLength) : super(color);
}

void main() {
  var circle = Circle("Red", 5.0);
  var square = Square("Blue", 4.0);

  print("Circle - Color: ${circle.color}, Radius: ${circle.radius}");
  print("Square - Color: ${square.color}, Side Length: ${square.sideLength}");
}

//Task 3.4
// Base class
class Employee {
  String name;
  double baseSalary;

  Employee(this.name, this.baseSalary);

  double calculateSalary() {
    return baseSalary;
  }
}

class Manager extends Employee {
  double bonus;

  Manager(String name, double baseSalary, this.bonus)
      : super(name, baseSalary);

  @override
  double calculateSalary() {
    return baseSalary + bonus;
  }
}

void main() {
  var emp = Employee("Alice", 3000);
  var mgr = Manager("Bob", 4000, 1500);

  print("${emp.name}'s Salary: \$${emp.calculateSalary()}");
  print("${mgr.name}'s Salary: \$${mgr.calculateSalary()}");
}

//Task 3.5
// Base class
class LibraryItem {
  String title;
  int id;

  LibraryItem(this.title, this.id);

  String getDetails() {
    return "Title: $title, ID: $id";
  }
}

class Book extends LibraryItem {
  String author;

  Book(String title, int id, this.author) : super(title, id);

  @override
  String getDetails() {
    return "Book - Title: $title, Author: $author, ID: $id";
  }
}

// Subclass DVD
class DVD extends LibraryItem {
  String director;

  DVD(String title, int id, this.director) : super(title, id);

  @override
  String getDetails() {
    return "DVD - Title: $title, Director: $director, ID: $id";
  }
}

void main() {
  var book = Book("2012", 1, "Timur Kapadze");
  var dvd = DVD("Uyda yolgiz", 2, "Xudoyberdi T");

  print(book.getDetails());
  print(dvd.getDetails());
}


//Mixins
//4.2
mixin Flyer {
  void fly() {
    print("Taking off!");
  }
}

class Bird with Flyer {
  String species;
  Bird(this.species);
}

class Plane with Flyer {
  String model;
  Plane(this.model);
}

void main() {
  var bird = Bird("Eagle");
  var plane = Plane("Boeing 747");

  bird.fly();
  plane.fly();
}

//Task 4.3
mixin Logger {
  void log(String message) {
    print("[LOG] $message");
  }
}

class DataService with Logger {
  void fetchData() {
    log("Fetching data");
  }
}
void main() {
  var service = DataService();
  service.fetchData();
}

//Task 4.4
mixin Validator {
  bool isEmailValid(String email) {
    return email.contains("@") && email.contains(".");
  }

  bool isPasswordStrong(String password) {
    return password.length > 8;
  }
}

class UserSignup with Validator {
  void validateUser(String email, String password) {
    print("Email valid: ${isEmailValid(email)}");
    print("Password strong: ${isPasswordStrong(password)}");
  }
}
void main() {
  var user = UserSignup();
  user.validateUser("test@example.com", "mypassword123");
}


*/


//Task 4.5
mixin Performer {
  void perform() {
    print("Performing on stage!");
  }
}

mixin Musician {
  void playInstrument() {
    print("Playing instrument!");
  }
}

class Artist {
  String name;
  Artist(this.name);
}

class Dancer extends Artist with Performer {
  Dancer(String name) : super(name);
}

class Guitarist extends Artist with Performer, Musician {
  Guitarist(String name) : super(name);
}
void main() {
  var dancer = Dancer("Anna");
  var guitarist = Guitarist("John");

  print("${dancer.name} is a dancer:");
  dancer.perform();

  print("\n${guitarist.name} is a guitarist:");
  guitarist.perform();
  guitarist.playInstrument();
}









  

