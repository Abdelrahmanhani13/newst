import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/enums/request_status_enums.dart';
import 'package:news_app/features/home/controller/home_cubit.dart';
import 'package:news_app/features/home/controller/home_state.dart';
import 'package:news_app/features/home/widgets/news_card.dart';
import 'package:news_app/features/home/widgets/shimmer_top_head_lines.dart';

class NewsListView extends StatelessWidget {
  /// If true → returns SliverList (for CustomScrollView)
  /// If false → returns regular ListView (for Column)
  final bool isSliver;

  const NewsListView({super.key, this.isSliver = false});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        switch (state.topHeadLinesState) {
          case RequestStatusEnums.loading:
            return isSliver
                ? SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) => buildNewsCardShimmer(), childCount: 8),
                  )
                : ListView.builder(itemCount: 8, itemBuilder: (context, index) => buildNewsCardShimmer());

          case RequestStatusEnums.error:
            final errorWidget = Center(
              child: Padding(
                padding: EdgeInsets.all(AppSizes.paddingLarge),
                child: Text(
                  state.everyThingErrorMessage.isNotEmpty
                      ? state.everyThingErrorMessage
                      : 'Something went wrong!',
                  style: TextStyle(color: Colors.red, fontSize: AppSizes.fs16),
                  textAlign: TextAlign.center,
                ),
              ),
            );

            return isSliver ? SliverToBoxAdapter(child: errorWidget) : errorWidget;

          case RequestStatusEnums.loaded:
            if (state.newsTopHeadlinesList.isEmpty) {
              const emptyWidget = Center(child: Text('No news available'));
              return isSliver ? const SliverToBoxAdapter(child: emptyWidget) : emptyWidget;
            }

            return isSliver
                ? SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final news = state.newsTopHeadlinesList[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizes.paddingRegular,
                          vertical: AppSizes.paddingNewsCardVertical,
                        ),
                        child: NewsCard(news: news),
                      );
                    }, childCount: state.newsTopHeadlinesList.length),
                  )
                : ListView.builder(
                    itemCount: state.newsTopHeadlinesList.length,
                    itemBuilder: (context, index) {
                      final news = state.newsTopHeadlinesList[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizes.paddingRegular,
                          vertical: AppSizes.paddingNewsCardVertical,
                        ),
                        child: NewsCard(news: news),
                      );
                    },
                  );
        }
      },
    );
  }
}
