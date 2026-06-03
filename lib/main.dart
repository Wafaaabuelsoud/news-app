import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:news_app/services/news_service.dart';

import 'package:news_app/views/home.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeView(),
    );
  }
}
