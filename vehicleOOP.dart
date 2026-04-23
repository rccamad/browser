abstract class Vehicle {
  String make, model;

  Vehicle(this.make, this.model);
  void startEngine();

  void displayInfo() {
    print("Make: ${make}");
    print("Model: ${model}");
  }
}

class Car extends Vehicle {
  int numberOfDoors;

  Car(super.make, super.model, this.numberOfDoors);

  void startEngine() {
    print("Car engine started");
  }
}

class Motorcycle extends Vehicle {
  bool hasSideCar;

  Motorcycle(super.make, super.model, this.hasSideCar);

  void startEngine() {
    print("Motorcycle engine started");
  }
}

void main() {
  List<Vehicle> vehicles = [
    Car("Honda", "City", 4),
    Motorcycle("Yamaha", "R15", false),
  ];

  for (var v in vehicles) {
    v.displayInfo();
    v.startEngine();
    print("-------------------");
  }
}
