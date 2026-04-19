import 'dart:async';

void main() async {
  Stream<int> countstream(int max) async* {
    for (int i = 1; i <= max; i++) {
      await Future.delayed(Duration(seconds: 5));
      yield i;
    }
  }

  final mystream = countstream(3);

  mystream.listen(
    (data) =>print("data received $data"),
    onError: (err)=>("Error:$err"),
    onDone: () => print("stream Closed"),
  );
}
