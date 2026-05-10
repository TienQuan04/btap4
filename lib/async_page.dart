import 'package:flutter/material.dart';

class AsyncPage extends StatefulWidget {
  @override
  State<AsyncPage> createState() => _AsyncPageState();
}

class _AsyncPageState extends State<AsyncPage> {
  String status = "Loading user...";

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    await Future.delayed(Duration(seconds: 3));
    setState(() => status = "User loaded successfully!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Async Exercise")),
      body: Center(child: Text(status, style: TextStyle(fontSize: 22))),
    );
  }
}
