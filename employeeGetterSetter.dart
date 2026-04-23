class Employee {
  String _name;
  double _hourlyRate;

  Employee(this._name, this._hourlyRate);

  set hourlyRate(double hourlyRate) {
    if (hourlyRate < 0) {
      _hourlyRate = 0;
      print("Hourly rate cannot be negative");
    } else {
      _hourlyRate = hourlyRate;
    }
  }

  double get getYearlSalary {
    return 2080 * _hourlyRate;
  }

  void display() {
    print("Employee name: ${_name}");
    print("Hourly Rate: ${_hourlyRate}");
  }
}

void main() {
  Employee e1 = Employee("Suraj", 500);
  e1.display();
  print("Yearly salary: ${e1.getYearlSalary}");

  print("\nUpdating hourly rate with negative value");
  e1.hourlyRate = -100;
  e1.display();
  print("Yearly Salary: ${e1.getYearlSalary}");

  print("\nUpdating hourly rate with positive rate");
  e1.hourlyRate = 800;
  e1.display();
  print("Yearly Salary: ${e1.getYearlSalary}");
}
