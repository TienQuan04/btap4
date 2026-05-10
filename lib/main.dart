import 'package:flutter/material.dart';
import 'list_view_page.dart';
import 'grid_view_page.dart';
import 'shared_pref_page.dart';
import 'async_page.dart';
import 'factorial_page.dart';

void main() {
  runApp(ExerciseApp());
}

class ExerciseApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercise Week 4',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeMenu(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeMenu extends StatelessWidget {
  final List<Map<String, dynamic>> menuItems = [
    {
      "title": "1. ListView Exercise",
      "page": ListViewPage(),
      "icon": Icons.list,
    },
    {
      "title": "2. GridView Exercise",
      "page": GridViewPage(),
      "icon": Icons.grid_view,
    },
    {
      "title": "3. Shared Preferences Exercise",
      "page": SharedPrefPage(),
      "icon": Icons.save,
    },
    {
      "title": "4. Async Programming",
      "page": AsyncPage(),
      "icon": Icons.access_time,
    },
    {
      "title": "5. Isolate Factorial",
      "page": FactorialPage(),
      "icon": Icons.calculate,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Exercise Week 4")),
      body: ListView.builder(
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];

          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: Icon(item["icon"], size: 32),
              title: Text(item["title"]),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item["page"]),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
