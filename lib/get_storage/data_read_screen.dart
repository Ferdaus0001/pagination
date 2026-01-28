import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class DataReadScreen extends StatefulWidget {
  const DataReadScreen({super.key});

  @override
  State<DataReadScreen> createState() => _DataReadScreenState();
}

class _DataReadScreenState extends State<DataReadScreen> {
  final box = GetStorage();

  @override
  Widget build(BuildContext context) {
    // 🔹 পুরো Map ডেটা পড়া হচ্ছে
    final Map<String, dynamic>? userData = box.read('userData');

    // 🔹 null হলে নিরাপদভাবে handle করা হচ্ছে
    final String? name = userData?['name'];
    final String? email = userData?['email'];
    final String? password = userData?['password'];

    return Scaffold(
      appBar: AppBar(title: const Text("Saved Data")),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              name != null ? 'My Name is $name' : 'No Name Found',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              email != null ? 'My Email is $email' : 'No Email Found',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              password != null ? 'My Password is $password' : 'No Password Found',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                box.remove('userData'); // শুধু এই ডেটা মুছে ফেলা হবে
                setState(() {});
              },
              child: const Text('Delete Data'),
            ),
          ],
        ),
      ),
    );
  }
}
