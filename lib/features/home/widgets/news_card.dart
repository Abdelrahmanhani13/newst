import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/widgets/custom_cached_network_image.dart';
import 'package:news_app/features/bookmark/controller/bookmark_cubit.dart';
import 'package:news_app/features/bookmark/controller/bookmark_state.dart';
import 'package:news_app/features/home/news_details_screen.dart';

class NewsCard extends StatelessWidget {
  final dynamic news;

  const NewsCard({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => NewsDetailsScreen(news: news)));
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // News Image
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
            child: CustomCachedNetworkImage(
              imageUrl: news.urlToImage ?? '',
              height: AppSizes.newsCardImageHeight,
              width: AppSizes.newsCardImageWidth,
            ),
          ),
          SizedBox(width: AppSizes.spaceMedium),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  news.title ?? '',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: AppSizes.fs16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff141414),
                  ),
                ),
                SizedBox(height: AppSizes.spaceMedium),

                // Author + Date + Bookmark Row
                Row(
                  children: [
                    CircleAvatar(
                      radius: AppSizes.avatarRadiusSmall,
                      backgroundImage: NetworkImage(news.urlToImage ?? ''),
                      backgroundColor: Colors.grey[300],
                    ),
                    SizedBox(width: AppSizes.spaceSmall),

                    Expanded(
                      child: Text(
                        news.author ?? 'Unknown Author',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: AppSizes.fs13, color: Colors.grey, fontWeight: FontWeight.w400),
                      ),
                    ),

                    Text(
                      _formatDate(news.publishedAt),
                      style: TextStyle(fontSize: AppSizes.fs12, color: Colors.grey, fontWeight: FontWeight.w400),
                    ),

                    SizedBox(width: AppSizes.spaceSmall),

                    BlocBuilder<BookmarkCubit, BookmarkState>(
                      builder: (context, state) {
                        final isBookmarked = context.read<BookmarkCubit>().isBookmarked(news);
                        return GestureDetector(
                          onTap: () {
                            context.read<BookmarkCubit>().toggleBookmark(news);
                          },
                          child: Icon(
                            isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                            size: AppSizes.iconSizeMedium,
                            color: isBookmarked ? Theme.of(context).primaryColor : Colors.grey,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Unknown date';

    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
