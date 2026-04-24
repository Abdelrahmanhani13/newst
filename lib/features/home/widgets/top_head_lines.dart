import 'package:flutter/material.dart';
import 'package:news_app/features/home/widgets/news_list_view.dart';

class TopHeadLines extends StatelessWidget {
  const TopHeadLines({super.key});

  @override
  Widget build(BuildContext context) {
    return const NewsListView(isSliver: true);
  }
}
