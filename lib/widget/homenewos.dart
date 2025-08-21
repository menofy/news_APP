import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/widget/news_tile.dart';

class homeNewos extends StatelessWidget {
   homeNewos({super.key,required this.newsmodel});

  List<NewsModel> newsmodel;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => NewsTile(newsModel: newsmodel[index]),
        childCount: newsmodel.length,
      ),
    );
  }
}
