import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ListTile Example',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('ListTile Example'),
        ),
        body: ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(32.0),
            child: Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0Al2alq3AgZE6yPmywTj_TERMLUnZLr-Eng&s',
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          title: GestureDetector(
            onTap: () {
              print('Title tapped');
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text('ListTile Title'),
                Text('ListTile Subtitle'),
              ],
            ),
          ),
          trailing: GestureDetector(
            onTap: () {
              print('Trailing icon tapped');
            },
            child: Icon(Icons.arrow_forward),
          ),
          onTap: () {
            print('ListTile tapped');
          },
        ),
      ),
    );
  }
}
