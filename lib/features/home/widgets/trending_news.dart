import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/enums/request_status_enums.dart';
import 'package:news_app/core/extensions/date_time.dart';
import 'package:news_app/core/widgets/custom_cached_network_image.dart';
import 'package:news_app/features/bookmark/controller/bookmark_cubit.dart';
import 'package:news_app/features/bookmark/controller/bookmark_state.dart';
import 'package:news_app/features/home/controller/home_cubit.dart';
import 'package:news_app/features/home/controller/home_state.dart';
import 'package:news_app/features/home/news_details_screen.dart';

class TrendingNews extends StatelessWidget {
  const TrendingNews({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.trendingNewsSectionHeight,
      child: Stack(
        children: [
          SizedBox(child: Image.asset('assets/images/images 2.png', fit: BoxFit.fill)),
          Positioned.fill(
            top: AppSizes.trendingNewsTopOffset,
            child: Column(
              children: [
                Image.asset('assets/images/Vector.png'),
                SizedBox(height: AppSizes.spaceXXSmall),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingRegular),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Trending News',
                        style: TextStyle(
                          fontSize: AppSizes.fs16,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xffFFFCFC),
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Text(
                          'View all',
                          style: TextStyle(
                            fontSize: AppSizes.fs14,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xffFFFCFC),
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSizes.spaceMedium),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingRegular),
                  child: SizedBox(
                    height: AppSizes.trendingNewsListHeight,
                    child: BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, state) {
                        switch (state.everyThingState) {
                          case RequestStatusEnums.loading:
                            return const Center(child: CircularProgressIndicator(color: Colors.white));

                          case RequestStatusEnums.loaded:
                            if (state.newsEveryThingList.isEmpty) {
                              return const Center(child: Text('No trending news'));
                            }
                            return ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: state.newsEveryThingList.take(5).length,
                              itemBuilder: (context, index) {
                                final news = state.newsEveryThingList[index];
                                return SizedBox(
                                  height: AppSizes.trendingNewsCardHeight,
                                  width: AppSizes.trendingNewsCardWidth,
                                  child: Padding(
                                    padding: EdgeInsets.all(AppSizes.paddingSmall),
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => NewsDetailsScreen(news: news)),
                                        );
                                      },
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
                                        child: Stack(
                                          children: [
                                            CustomCachedNetworkImage(
                                              imageUrl: news.urlToImage,
                                              width: double.infinity,
                                              height: double.infinity,
                                            ),
                                            Positioned.fill(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                    colors: [
                                                      Colors.black.withValues(alpha: 0.3),
                                                      Colors.black.withValues(alpha: 0.7),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: AppSizes.spaceMedium,
                                              right: AppSizes.spaceMedium,
                                              child: BlocBuilder<BookmarkCubit, BookmarkState>(
                                                builder: (context, bookmarkState) {
                                                  final isBookmarked = context.read<BookmarkCubit>().isBookmarked(news);
                                                  return GestureDetector(
                                                    onTap: () {
                                                      context.read<BookmarkCubit>().toggleBookmark(news);
                                                    },
                                                    child: Icon(
                                                      isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                                                      color: Colors.white,
                                                      size: AppSizes.iconSizeMedium,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                            Positioned(
                                              bottom: AppSizes.spaceMedium,
                                              left: AppSizes.spaceMedium,
                                              right: AppSizes.spaceMedium,
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    state.newsEveryThingList[index].title,
                                                    style: TextStyle(
                                                      fontSize: AppSizes.fs14,
                                                      fontWeight: FontWeight.w400,
                                                      color: const Color(0xffFFFCFC),
                                                    ),
                                                    maxLines: 2,
                                                  ),
                                                  SizedBox(height: AppSizes.spaceXXSmall),
                                                  Row(
                                                    children: [
                                                      CircleAvatar(
                                                        radius: AppSizes.avatarRadiusSmall,
                                                        backgroundImage: NetworkImage(
                                                          state.newsEveryThingList[index].urlToImage,
                                                        ),
                                                      ),
                                                      SizedBox(width: AppSizes.spaceXXSmall),
                                                      Text(
                                                        state.newsEveryThingList[index].author,
                                                        style: TextStyle(
                                                          fontSize: AppSizes.fs12,
                                                          fontWeight: FontWeight.w400,
                                                          color: const Color(0xffFFFCFC),
                                                        ),
                                                      ),
                                                      SizedBox(width: AppSizes.spaceAuthorDateGap),
                                                      Text(
                                                        state.newsEveryThingList[index].publishedAt.formatDateTime(),
                                                        style: TextStyle(
                                                          fontSize: AppSizes.fs12,
                                                          fontWeight: FontWeight.w400,
                                                          color: const Color(0xffFFFCFC),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );

                          case RequestStatusEnums.error:
                            return Center(
                              child: Text(
                                state.everyThingErrorMessage,
                                style: const TextStyle(color: Colors.red),
                                textAlign: TextAlign.center,
                              ),
                            );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
