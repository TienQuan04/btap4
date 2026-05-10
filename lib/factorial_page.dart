import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

BigInt factorial(int n) {
  BigInt result = BigInt.one;
  for (int i = 1; i <= n; i++) {
    result *= BigInt.from(i);
  }
  return result;
}

class FactorialPage extends StatefulWidget {
  @override
  State<FactorialPage> createState() => _FactorialPageState();
}

class _FactorialPageState extends State<FactorialPage> {
  String output = "";

  Future<void> runFactorial() async {
    setState(() => output = "Calculating...");
    BigInt result = await compute(factorial, 30000);
    setState(() => output = "Done! Result length: ${result.toString().length} digits");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Isolate Factorial")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: runFactorial, child: Text("Run Factorial")),
            SizedBox(height: 20),
            Text(output),
          ],
        ),
      ),
    );
  }
}
