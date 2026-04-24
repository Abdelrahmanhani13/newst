import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/features/bookmark/controller/bookmark_cubit.dart';
import 'package:news_app/features/bookmark/controller/bookmark_state.dart';
import 'package:news_app/features/home/widgets/news_card.dart';

class BookMark extends StatelessWidget {
  const BookMark({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Bookmarks',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocBuilder<BookmarkCubit, BookmarkState>(
        builder: (context, state) {
          final bookmarks = state is BookmarkLoaded ? state.bookmarks : [];
          if (bookmarks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_border, size: 60, color: Colors.grey[400]),
                  SizedBox(height: AppSizes.spaceMedium),
                  Text(
                    'No bookmarks yet',
                    style: TextStyle(fontSize: AppSizes.fs18, color: Colors.grey[600], fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: EdgeInsets.all(AppSizes.paddingRegular),
            itemCount: bookmarks.length,
            separatorBuilder: (context, index) => SizedBox(height: AppSizes.spaceMedium),
            itemBuilder: (context, index) {
              return NewsCard(news: bookmarks[index]);
            },
          );
        },
      ),
    );
  }
}
