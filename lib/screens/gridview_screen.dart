import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  final List<Map<String, dynamic>> items = const [
    {'name': 'Mountain', 'icon': Icons.terrain},
    {'name': 'Ocean', 'icon': Icons.water},
    {'name': 'Forest', 'icon': Icons.park},
    {'name': 'Desert', 'icon': Icons.wb_sunny},
    {'name': 'City', 'icon': Icons.location_city},
    {'name': 'River', 'icon': Icons.waves},
    {'name': 'Jungle', 'icon': Icons.forest},
    {'name': 'Snow', 'icon': Icons.ac_unit},
    {'name': 'Volcano', 'icon': Icons.local_fire_department},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GridView Screen'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(items[index]['icon'] as IconData, size: 36),
                const SizedBox(height: 8),
                Text(items[index]['name'] as String),
              ],
            ),
          );
        },
      ),
    );
  }
}
