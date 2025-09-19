import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kara Savana Sajol',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Kara Savana Sajol'),
          leading: IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {          
            },
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {           
              },
            ),
            IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {                
              },
            ),
          ],
          backgroundColor: Colors.blueGrey,
          toolbarHeight: 70,
          titleSpacing: 20,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  color: Colors.red,
                  margin: const EdgeInsets.all(8.0),
                  padding: const EdgeInsets.all(12.0),
                  child: const Text(
                    'Container 1',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Container(
                  color: Colors.green,
                  margin: const EdgeInsets.all(10.0),
                  padding: const EdgeInsets.all(15.0),
                  child: const Text(
                    'Container 2',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(8.0),
                padding: const EdgeInsets.all(20.0),
                color: Colors.blue,
                child: const Center(
                  child: Text(
                    'Expanded Widget with padding/margin',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.all(8.0),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: const Text(
                'Text widget styled with padding/margin',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.black87,
                ),
              ),
            ),
            
            Container(
              margin: const EdgeInsets.all(15.0),
              child: Image.network(
                'https://pethelpful.com/.image/c_fill,g_faces:center/MTk2ODE4MDMyNDkwNzE4Mjcw/newborn-kitten-care-the-first-six-weeks.jpg',
                height: 100,
              ),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
