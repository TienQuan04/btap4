import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget {
  final List<Map<String, String>> contacts = List.generate(
    20,
        (i) => {
      "name": "Contact ${i + 1}",
      "phone": "0123 456 78${i % 10}",
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contact List")),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text(contacts[index]["name"]!),
            subtitle: Text(contacts[index]["phone"]!),
          );
        },
      ),
    );
  }
}
