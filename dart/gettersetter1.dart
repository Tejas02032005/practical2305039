class A {
  var name;

  void set name_method(String name) {
    this.name = name;
  }

  String get name_method {
    return name;
  }
}

void main() {
  A obj = A();
  obj.name_method = 'Tejas';
  print(obj.name_method);
}
