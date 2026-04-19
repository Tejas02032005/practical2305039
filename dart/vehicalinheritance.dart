abstract class Vehicle {
  String make;
  String model;

  Vehicle(this.make, this.model);

  void startEngine();

  void displayInfo() {
    print("Vehicle: $make $model");
  }
}

class Car extends Vehicle {
  int numberOfDoors;

  Car(String make, String model, this.numberOfDoors)
      : super(make, model);

  @override
  void startEngine() {
    print("Car starts with a smooth turn of a key");
  }

  @override
  void displayInfo() {
    super.displayInfo();
    print("Doors: $numberOfDoors");
  }
}

class Motorcycle extends Vehicle {
  bool hasSideCar;

  Motorcycle(String make, String model, this.hasSideCar)
      : super(make, model);

  @override
  void startEngine() {
    print("Motorcycle engine starts with a roar");
  }

  @override
  void displayInfo() {
    super.displayInfo();
    print("Has sidecar: $hasSideCar");
  }
}

void main() {
  List<Vehicle> vehicles = [
    Car('Toyota', 'Celica', 4),
    Motorcycle('Harley', 'Sportster', false),
    Car('BMW', 'M4', 2),
  ];

  for (var vehicle in vehicles) {
    vehicle.displayInfo();
    vehicle.startEngine();
    print("-" * 20);
  }
}