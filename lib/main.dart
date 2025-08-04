import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);  // Added key and const constructor

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Digital ID Card',
      debugShowCheckedModeBanner: false,
      home: IDCard(),
    );
  }
}

class IDCard extends StatelessWidget {
  const IDCard({Key? key}) : super(key: key);  // Added key and const constructor

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF1FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF607D8B),
        centerTitle: true,
        title: const Text(
          'Digital ID Card',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/2130000.jpg'),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Takwa Tavassum',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Batch: 61st, Department of CSE',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                ),
                const Divider(height: 30, thickness: 1),
                const ListTile(
                  leading: Icon(Icons.badge),
                  title: Text('ID: 0182310012101213'),
                ),
                const ListTile(
                  leading: Icon(Icons.email),
                  title: Text('Email: takwatabassum512@gmail.com'),
                ),
                const ListTile(
                  leading: Icon(Icons.phone),
                  title: Text('Phone: +8801730658944'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}