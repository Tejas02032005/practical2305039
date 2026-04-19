class Circle {
  double _radius = 2;

  double get radius => _radius;

  set radius(double value) {
    if (value > 0) {
      _radius = value;
    } else {
      print("radius must be positive");
    }
  }
}
  void main() {
    var myCircle = Circle();
    print("intial radius :${myCircle.radius}");

    myCircle.radius=65;
    print("new radius :${myCircle.radius}");

    myCircle.radius=-65;
    print("new radius after invalid input :${myCircle.radius}");
  }

