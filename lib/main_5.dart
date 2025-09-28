import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // appBar: AppBar( //Way 1
        //   title: Padding(
        //     padding: const EdgeInsets.all(8.0),
        //     child: Row(
        //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //       crossAxisAlignment: CrossAxisAlignment.center,
        //       children: [
        //         Column(
        //           crossAxisAlignment: CrossAxisAlignment.start,
        //           children: [
        //             Text(
        //               'Welcome back',
        //               style: TextStyle(fontSize: 16),
        //             ),
        //             Text('Aron Nguyen'),
        //           ],
        //         ),
        //         Stack(
        //           children: [
        //             Container(
        //               padding: const EdgeInsets.all(12.0),
        //               child: Icon(Icons.shopping_cart_checkout_outlined),
        //             ),
        //             Positioned(
        //               right: 4,
        //               top: 4,
        //               child: Container(
        //                 width: 16,
        //                 height: 16,
        //                 decoration: BoxDecoration(
        //                   color: const Color.fromARGB(255, 215, 89, 80),
        //                   borderRadius: BorderRadius.circular(8),
        //                 ),
        //                 child: Center(
        //                   child: Text(
        //                     '3',
        //                     style: TextStyle(
        //                       color: Colors.white,
        //                       fontSize: 10,
        //                       fontWeight: FontWeight.bold,
        //                     ),
        //                   ),
        //                 ),
        //               ),
        //             ),
        //           ],
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
        appBar: AppBar(
          titleSpacing: 16,
          actionsPadding: EdgeInsets.only(right: 8),
          title: SizedBox(
            height: 48,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  'Aron Nguyen',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          actions: [
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(12.0),
                  child: Icon(Icons.shopping_cart_checkout_outlined),
                ),
                Positioned(
                  right: 4,
                  top: 4,

                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 215, 89, 80),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        '3',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Color.fromARGB(255, 202, 202, 202),

                        hintText: 'Enter a search term',
                        hintStyle: TextStyle(
                          color: const Color.fromARGB(135, 103, 103, 103),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: const Color.fromARGB(135, 103, 103, 103),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  GestureDetector(
                    onTap: () {
                      print('Filter icon tapped');
                    },
                    child: Container(
                      padding: EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 222, 144, 54),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.filter_list, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 75, 159, 182),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Center(
                          child: Icon(
                            Icons.image,
                            size: 80,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Image Here',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.circle,
                        size: 12,
                        color: Color.fromARGB(255, 222, 144, 54),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.circle,
                        size: 12,
                        color: Color.fromARGB(135, 103, 103, 103),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.circle,
                        size: 12,
                        color: Color.fromARGB(135, 103, 103, 103),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.circle,
                        size: 12,
                        color: Color.fromARGB(135, 103, 103, 103),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: GridView.count(
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  buildGrid(title: 'Music', icon: Icons.music_note),
                  buildGrid(title: 'Property', icon: Icons.factory),
                  buildGrid(title: 'Game', icon: Icons.videogame_asset),
                  buildGrid(title: 'Gadget', icon: Icons.phone_android),
                  buildGrid(title: 'Electronic', icon: Icons.tv),
                  buildGrid(title: 'Property', icon: Icons.cut),
                  buildGrid(title: 'Game', icon: Icons.gamepad),
                  buildGrid(title: 'Book', icon: Icons.book),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Best Seller',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      Text(
                        'See All',
                        style: TextStyle(
                          color: Color.fromARGB(255, 222, 144, 54),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return buildInfoCard(title: infoName[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildGrid({required String title, required IconData icon}) {
  return Column(
    children: [
      Container(
        height: 48,
        width: 48,
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 234, 234, 234),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(
          icon,
          color: Color.fromARGB(255, 75, 159, 182),
        ),
      ),
      SizedBox(height: 8),
      Text(title),
    ],
  );
}

Widget buildInfoCard({required String title}) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(12, 0, 0, 0),
    child: Column(
      children: [
        Container(
          height: 120,
          width: 160,
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 75, 159, 182),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Icon(
                  Icons.image,
                  size: 60,
                  color: Colors.white,
                ),
              ),
              Text(
                'Image Here',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.all(8),
          width: 160,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 238, 238, 238),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title),
              Row(
                children: [
                  Icon(
                    Icons.star,
                    size: 16,
                    color: Color.fromARGB(255, 222, 144, 54),
                  ),
                  Icon(
                    Icons.star,
                    size: 16,
                    color: Color.fromARGB(255, 222, 144, 54),
                  ),
                  Icon(
                    Icons.star,
                    size: 16,
                    color: Color.fromARGB(255, 222, 144, 54),
                  ),
                  Icon(
                    Icons.star,
                    size: 16,
                    color: Color.fromARGB(255, 222, 144, 54),
                  ),
                  Icon(
                    Icons.star,
                    size: 16,
                    color: Color.fromARGB(135, 103, 103, 103),
                  ),
                  SizedBox(width: 8),
                  Text('4.0'),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

List<String> infoName = ['Plant', 'Lamp', 'Chair', 'Flower', 'Grass'];
