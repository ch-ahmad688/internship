import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internship/Portfolio/homepage_controller.dart';
import 'package:internship/Quota/quota_screen.dart';

import 'Portfolio/Read.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Profile App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        primarySwatch: Colors.indigo,
      ),
      home: QuotaScreen(),
    );
  }
}