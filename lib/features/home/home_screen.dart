import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/datasource/remote_data/api_service.dart';
import 'package:news_app/features/home/controller/home_cubit.dart';
import 'package:news_app/features/home/controller/home_state.dart';
import 'package:news_app/features/home/repos/news_repo.dart';
import 'package:news_app/features/home/widgets/category_list.dart';
import 'package:news_app/features/home/widgets/top_head_lines.dart';
import 'package:news_app/features/home/widgets/trending_news.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => HomeCubit(NewsRepo(ApiService())),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (BuildContext context, HomeState state) => const Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: TrendingNews()),
              SliverToBoxAdapter(child: CategoryList()),
              TopHeadLines(),
            ],
          ),
        ),
      ),
    );
  }
}
