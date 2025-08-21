// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:news_app/widget/news_listView_bilder.dart';

class CategoryView extends StatelessWidget {
  CategoryView({Key? key, required this.category}) : super(key: key);
  final String category;

  final List<Map<String, String>> items = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(category[0].toUpperCase() + category.substring(1)),
      ),
      body: CustomScrollView(slivers: [newsListView(category: category)]),
    );
  }
}
