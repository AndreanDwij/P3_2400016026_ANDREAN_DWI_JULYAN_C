import 'package:flutter/material.dart';
import '../widgets/list_item.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, String>> data = List.generate(
    10,
    (index) => {
      "title": "Item $index",
      "desc": "Deskripsi untuk item ke-$index",
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("List App"),
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return ListItem(
            title: data[index]["title"]!,
            description: data[index]["desc"]!,
          );
        },
      ),
    );
  }
}