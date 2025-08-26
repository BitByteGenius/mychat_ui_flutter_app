import 'package:flutter/material.dart';
import 'whatapp_home.dart';

void main() => runApp( MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "MyChat",
      theme: ThemeData(
        primaryColor:  Color.fromARGB(255, 244, 238, 240),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: Color.fromARGB(255, 138, 111, 15), 
        ),
       ),
       home: WhatappHome(),
    );
  }
}
