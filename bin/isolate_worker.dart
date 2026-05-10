import 'dart:isolate';
import 'dart:math';

void worker(SendPort mainSendPort) {
  final random = Random();
  int counter = 0;

  final port = ReceivePort();
  mainSendPort.send(port.sendPort);

  port.listen((message) {
    if (message == "STOP") {
      Isolate.exit();
    }
  });

  // send number every second
  Stream.periodic(Duration(seconds: 1), (_) => random.nextInt(20)).listen((value) {
    mainSendPort.send(value);
  });
}

void main() async {
  int sum = 0;

  final receivePort = ReceivePort();
  await Isolate.spawn(worker, receivePort.sendPort);

  SendPort? workerPort;

  receivePort.listen((message) {
    if (message is SendPort) {
      workerPort = message;
    } else if (message is int) {
      sum += message;
      print("Received: $message, sum = $sum");

      if (sum > 100) {
        workerPort?.send("STOP");
      }
    }
  });
}
