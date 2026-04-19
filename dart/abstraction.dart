

abstract class human {
  Eye();
}

class male extends human {
  @override
  Eye() {
    print("for watching");
  }
}

class female extends human {
  @override
  Eye() {
    print("for cooking");
  }
}

void main() {
  male obj = male();
  obj.Eye();
  female obj1 = female();
  obj1.Eye();
}
