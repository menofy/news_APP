// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:news_app/pages/category_view.dart';

class catecoryCard extends StatelessWidget {
  const catecoryCard({Key? key, required this.items}) : super(key: key);

  final List<Map<String, String>> items;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // physics: NeverScrollableScrollPhysics(),
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemCount: items.length,
      itemBuilder: (context, i) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return CategoryView(category: items[i]['category']!);
                },
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),

                  child: Image.asset(items[i]['image']!, fit: BoxFit.contain),
                ),

                Container(
                  child: Text(
                    items[i]['title']!,
                    style: TextStyle(
                      fontSize: 35,
                      color: const Color.fromARGB(255, 228, 223, 207),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
