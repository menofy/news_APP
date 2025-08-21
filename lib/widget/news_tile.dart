// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart' show Dio;
import 'package:flutter/material.dart';

import 'package:news_app/models/news_model.dart';
import 'package:news_app/services/news_sevrices.dart';

class NewsTile extends StatelessWidget {
  NewsTile({Key? key, required this.newsModel}) : super(key: key);

  final NewsModel newsModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Image.network(
              newsModel.image,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 200,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.broken_image, size: 50),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Text(
            newsModel.title,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Text(
            newsModel.subTitle,
            style: TextStyle(
              fontSize: 22,
              color: const Color.fromARGB(255, 119, 118, 118),
            ),
            textDirection: TextDirection.rtl,
          ),
        ),
        SizedBox(height: 15),
      ],
    );
  }
}
