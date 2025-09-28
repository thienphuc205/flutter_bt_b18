import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 238, 244, 238),
          title: Padding(
            padding: const EdgeInsets.fromLTRB(8, 32, 8, 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      Text(
                        'Your Balance',
                        style: TextStyle(fontSize: 14),
                      ),
                      Text(
                        '\$1,700.00',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 90, 145, 58),
                  radius: 20,
                ),
              ],
            ),
          ),
        ),
        body: Container(
          color: Color.fromARGB(255, 238, 244, 238),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 90, 145, 58),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 24, bottom: 32),
                      child: Text(
                        'Buy Orange 10Kg \nGet discount 25%',
                        style: TextStyle(
                          color: const Color.fromRGBO(246, 246, 246, 1),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),
                SizedBox(
                  child: Text(
                    'For you',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: itemWidget(body: 'Fruit', url: 'orange'),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: itemWidget(body: 'Vegetable', url: 'salad'),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: itemWidget(body: 'Cookies', url: 'donut'),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: itemWidget(body: 'Meat', url: 'meat'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget cta() {
  return ElevatedButton(
    onPressed: () {},
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 69, 157, 72),
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 12,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: const [
        Text(
          'Get Started',
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
        SizedBox(width: 12),
        Icon(Icons.arrow_forward, color: Colors.white),
      ],
    ),
  );
}

Widget itemWidget({String body = '', String url = ''}) {
  return Container(
    padding: EdgeInsets.all(32),
    height: 180,
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 255, 255, 255),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/$url.png',
          width: 52,
          height: 52,
        ),
        SizedBox(height: 32),
        Text(
          body,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
        ),
      ],
    ),
  );
}
