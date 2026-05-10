import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefPage extends StatefulWidget {
  @override
  State<SharedPrefPage> createState() => _SharedPrefPageState();
}

class _SharedPrefPageState extends State<SharedPrefPage> {
  TextEditingController nameController = TextEditingController();
  String displayName = "Chưa có dữ liệu";

  Future<void> saveName() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", nameController.text);
  }

  Future<void> showName() async {
    final prefs = await SharedPreferences.getInstance();
    String? name = prefs.getString("username");
    setState(() {
      displayName = name ?? "Không có dữ liệu";
    });
  }

  Future<void> clearName() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("username");
    setState(() => displayName = "Đã xóa!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Shared Preferences")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Enter name"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: saveName, child: Text("Save Name")),
            ElevatedButton(onPressed: showName, child: Text("Show Name")),
            ElevatedButton(onPressed: clearName, child: Text("Clear")),
            SizedBox(height: 20),
            Text(displayName, style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
