import 'dart:async';

void main() async {
  Stream<int> countstream = Stream.fromIterable([
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
  ]);

  Stream<String> transformedstream = countstream
      .where((n) => n % 2 == 0)
      .map((n) => n*2)
      .take(3)
      .map((n) => "Processed: $n");

  print("starting string processing...");

  await for (var event in transformedstream) {
    print(event);
  }

  print("stream completed");
}
