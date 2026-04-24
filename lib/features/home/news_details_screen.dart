import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/extensions/date_time.dart';
import 'package:news_app/core/widgets/custom_cached_network_image.dart';
import 'package:news_app/features/bookmark/controller/bookmark_cubit.dart';
import 'package:news_app/features/bookmark/controller/bookmark_state.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

class NewsDetailsScreen extends StatelessWidget {
  final NewsArticleModel news;

  const NewsDetailsScreen({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          BlocBuilder<BookmarkCubit, BookmarkState>(
            builder: (context, state) {
              final isBookmarked = context.read<BookmarkCubit>().isBookmarked(news);
              return IconButton(
                icon: Icon(
                  isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  color: isBookmarked ? Theme.of(context).primaryColor : Colors.black,
                ),
                onPressed: () {
                  context.read<BookmarkCubit>().toggleBookmark(news);
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Static Image
            if (news.urlToImage.isNotEmpty)
              CustomCachedNetworkImage(imageUrl: news.urlToImage, height: 250, width: double.infinity)
            else
              Container(
                height: 250,
                width: double.infinity,
                color: Colors.grey[200],
                child: const Icon(Icons.image, size: 50, color: Colors.grey),
              ),

            // Content Area
            Padding(
              padding: EdgeInsets.all(AppSizes.paddingRegular),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    news.title,
                    style: TextStyle(
                      fontSize: AppSizes.fs20,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff141414),
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: AppSizes.spaceMedium),

                  // Author and Date Row
                  Row(
                    children: [
                      CircleAvatar(
                        radius: AppSizes.avatarRadiusSmall,
                        backgroundImage: news.urlToImage.isNotEmpty ? NetworkImage(news.urlToImage) : null,
                        backgroundColor: Colors.grey[300],
                      ),
                      SizedBox(width: AppSizes.spaceSmall),
                      Expanded(
                        child: Text(
                          news.author.isNotEmpty ? news.author : 'Unknown Author',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: AppSizes.fs14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xff141414),
                          ),
                        ),
                      ),
                      Text(
                        news.publishedAt.formatDateTime(),
                        style: TextStyle(fontSize: AppSizes.fs13, fontWeight: FontWeight.w400, color: Colors.grey),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.spaceLarge),

                  // Description
                  if (news.description.isNotEmpty) ...[
                    Text(
                      news.description,
                      style: TextStyle(
                        fontSize: AppSizes.fs16,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff4E4B66),
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: AppSizes.spaceMedium),
                  ],

                  // Main Content
                  if (news.content.isNotEmpty)
                    Text(
                      news.content.replaceAll(RegExp(r'\[\+\d+ chars\]'), ''), // clean up api trailing text
                      style: TextStyle(
                        fontSize: AppSizes.fs16,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff4E4B66),
                        height: 1.6,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
