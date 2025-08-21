// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'package:news_app/models/news_model.dart';
import 'package:news_app/services/news_sevrices.dart';
import 'package:news_app/widget/homenewos.dart';

class newsListView extends StatefulWidget {
  newsListView({Key? key, required this.category}) : super(key: key);

  final String category;

  @override
  State<newsListView> createState() => _newsListViewState();
}

class _newsListViewState extends State<newsListView> {
  var future;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    future = NewsServices(Dio()).getNews(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<NewsModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return homeNewos(newsmodel: snapshot.data!);
        } else if (snapshot.hasError) {
          return SliverToBoxAdapter(
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.7,
              child: Center(
                child: Text(
                  'There’s nothing to show at the moment',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        } else {
          return SliverToBoxAdapter(
            child: Center(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
          );
        }
      },
    );
  }
}
