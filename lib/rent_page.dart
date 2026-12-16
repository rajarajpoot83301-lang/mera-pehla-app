import 'package:flutter/material.dart';

class RentPage extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {'name': 'Car', 'icon': Icons.directions_car, 'color': Colors.blue},
    {'name': 'Bike', 'icon': Icons.two_wheeler, 'color': Colors.orange},
    {'name': 'Watch', 'icon': Icons.watch, 'color': Colors.purple},
    {'name': 'Kapde', 'icon': Icons.checkroom, 'color': Colors.pink},
    {'name': 'Room', 'icon': Icons.bed, 'color': Colors.teal},
    {'name': 'Hotel', 'icon': Icons.hotel, 'color': Colors.red},
    {'name': 'Camera', 'icon': Icons.camera_alt, 'color': Colors.brown},
    {'name': 'Laptop', 'icon': Icons.laptop, 'color': Colors.green},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Rent Pe Lo')),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(categories[index]['icon'], size: 50, color: categories[index]['color']),
                SizedBox(height: 10),
                Text(categories[index]['name'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          );
        },
      ),
    );
  }
}