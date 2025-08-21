import 'package:flutter/material.dart';
import 'package:news_app/pages/category_view.dart';
import 'package:news_app/widget/catecorycard.dart';
import 'package:news_app/widget/news_listView_bilder.dart';
import 'package:news_app/widget/rechText.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

final List<Map<String, String>> items = [
  {
    'image': 'assets/business.avif',
    'title': 'Business',
    'category': 'business',
  },
  {
    'image': 'assets/entertaiment.avif',
    'title': 'Entertainment',
    'category': 'entertainment',
  },
  {
    'image': 'assets/general.avif',
    'title': 'General',
    'category': 'general',
  },
  {
    'image': 'assets/health.avif',
    'title': 'Health',
    'category': 'health',
  },
  {
    'image': 'assets/science.avif',
    'title': 'Science',
    'category': 'science',
  },
  {
    'image': 'assets/sports.avif',
    'title': 'Sports',
    'category': 'sports',
  },
  {
    'image': 'assets/technology.jpeg',
    'title': 'Technology',
    'category': 'technology',
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, centerTitle: true, title: rechtext()),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: 200,
              child: 
                 catecoryCard(items: items),
              
            ),
          ),
          

          newsListView(category: 'general',),
        ],
      ),
    );
  }
}

