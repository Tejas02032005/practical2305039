import 'dart:async';

void main() {
  final Controller = StreamController<String>.broadcast();

  final stream = Controller.stream;

  final subscription1 = stream.listen(
    (data) => print("listener 1 received : $data"),
    onError: (err) => print("listener 1 err : $err "),
    onDone: () => print("Listener 1 stream closed"),
  );

  final subscription2 = stream.listen(
    (data) => print("listener 2 received $data"),
    onError: (err) => ("listener 2 err $err"),
    onDone: () => print("Listener 2 stream closed"),
  );

  Controller.sink.add("hello");
  Controller.sink.add("world");
  Controller.close();
}
