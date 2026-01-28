import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';

import 'SliverList.dart';
import 'get_storage/get_storage_screen.dart';
import 'get_storage/page_scren.dart';
import 'lazy_loading_scren.dart';
import 'muilty_scorllaer_controller_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(  MyApp());
}

class MyApp extends StatelessWidget {
    MyApp({super.key});


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MultiScrollerControllerScreen(),
    );
  }
}


