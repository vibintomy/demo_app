import 'dart:async';

class CounterStream {
  int _counter = 0;

  // StreamController for broadcasting counter values
  final _controller = StreamController<int>.broadcast();

  Stream<int> get counterStream => _controller.stream;

  void increment() {
    _counter++;
    _controller.sink.add(_counter);
  }

  void dispose() {
    _controller.close();
  }
}
