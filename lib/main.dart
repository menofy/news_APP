import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/pages/homePage.dart';
import 'package:news_app/services/news_sevrices.dart';

void main() {
  runApp(MyApp());
}

final dio = Dio();

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Homepage());
  }
}
