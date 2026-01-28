import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get_storages/get_storage/data_read_screen.dart';

class GetStorageScreen extends StatefulWidget {
  const GetStorageScreen({super.key});

  @override
  State<GetStorageScreen> createState() => _GetStorageScreenState();
}

class _GetStorageScreenState extends State<GetStorageScreen> {
  final box = GetStorage();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetStorage Example')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Enter Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Enter Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(
                labelText: "Enter Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Save Button
            ElevatedButton(
              onPressed: () {
              final userdata = {
                'name': nameController.text,
                'email': emailController.text,
                'password':passwordController.text,
              };
                // Snackbar দেখানো
                Get.snackbar('Success', 'User data saved successfully!');
              box.write('userData', userdata);


              },
              child: const Text('Save Data'),
            ),

            const SizedBox(height: 10),

            // 🔹 Read Screen এ যাওয়া
            ElevatedButton(
              onPressed: () {
                print('Saved Map Data: ${box.read('userData')}');
                Get.to(DataReadScreen());
              },
              child: const Text('Go To Read Screen'),
            ),
          ],
        ),
      ),
    );
  }
}
