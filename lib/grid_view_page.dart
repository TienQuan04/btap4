import 'package:flutter/material.dart';

class GridViewPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = List.generate(12, (i) => "Item ${i + 1}");

    return Scaffold(
      appBar: AppBar(title: Text("GridView Exercise")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            Text(
              "Fixed Column Grid",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            // GridView.count
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  for (int i = 0; i < items.length; i++)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.image, size: 40),
                          SizedBox(height: 8),
                          Text(items[i]),
                        ],
                      ),
                    )
                ],
              ),
            ),

            SizedBox(height: 20),
            Text(
              "Responsive Grid",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            // GridView.extent
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.extent(
                maxCrossAxisExtent: 150,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  for (int i = 0; i < items.length; i++)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.orange.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.star, size: 40),
                          SizedBox(height: 8),
                          Text(items[i]),
                        ],
                      ),
                    )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
