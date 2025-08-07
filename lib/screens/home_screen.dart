import 'package:flutter/material.dart';
import '../screens/login.dart'; // Make sure this exists

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> dummyItems = const [
    'apple',
    'banana',
    'mango',
    'orange',
    'grapes',
    'watermelon',
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false; // Prevent back navigation
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Home', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.purpleAccent,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
        body: Center(
          child: ListView.builder(
            itemCount: dummyItems.length, // ✅ Correct placement
            itemBuilder: (context, index) {
              return ListTile(title: Text(dummyItems[index]));
            },
          ),
        ),
      ),
    );
  }
}
