import 'package:flutter/material.dart';

void main() {
  runApp(const ProductItems());
}

class ProductItems extends StatelessWidget {
  const ProductItems({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.arrow_back),
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(24.0, 8.0, 24.0, 12.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                listItems(
                  title: 'Orange',
                  description: '1000 ready stocks',
                  price: 99.99,
                ),
                SizedBox(height: 24),
                Divider(),
                SizedBox(height: 24),
                listItems(
                  title: 'Apple',
                  description: '1000 ready stocks',
                  price: 10.99,
                ),
                SizedBox(height: 24),
                Divider(),

                SizedBox(height: 24),
                listItems(
                  title: 'Banana',
                  description: '1000 ready stocks',
                  price: 21.99,
                ),
                SizedBox(height: 24),
                Divider(),

                SizedBox(height: 24),
                listItems(
                  title: 'Carrot',
                  description: '1000 ready stocks',
                  price: 32.99,
                ),
                SizedBox(height: 24),
                Divider(),

                SizedBox(height: 24),
                listItems(
                  title: 'Cucumber',
                  description: '1000 ready stocks',
                  price: 19.99,
                ),
                SizedBox(height: 24),
                Divider(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget listItems({
  required String title,
  required String description,
  required double price,
}) {
  return Row(
    mainAxisSize: MainAxisSize.max,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 90, 145, 58),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          SizedBox(width: 16),
          SizedBox(
            height: 88,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(description, style: TextStyle(fontSize: 14)),
                Text(
                  '\$$price',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
          ),
        ],
      ),
      Icon(
        Icons.favorite_border_outlined,
        size: 32,
        color: const Color.fromARGB(255, 96, 96, 96),
      ),
    ],
  );
}
