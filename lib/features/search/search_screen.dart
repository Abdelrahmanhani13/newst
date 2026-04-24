import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/datasource/remote_data/api_service.dart';
import 'package:news_app/features/home/news_details_screen.dart';
import 'package:news_app/features/home/repos/news_repo.dart';
import 'package:news_app/features/search/controller/search_cubit.dart';
import 'package:news_app/features/search/controller/search_state.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) {
        return SearchCubit(NewsRepo(ApiService()));
      },
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<SearchCubit, SearchState>(
            builder: (BuildContext context, state) {
              final cubit = context.read<SearchCubit>();
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    SizedBox(height: AppSizes.paddingMedium),
                    Center(
                      child: Text(
                        'Search',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                    SizedBox(height: AppSizes.paddingLarge),
                    TextField(
                      controller: cubit.searchController,
                      onChanged: (value) {
                        cubit.getEveryThing();
                      },
                      decoration: const InputDecoration(
                        hintText: 'Search',
                        hintStyle: TextStyle(color: Color(0xffA0A0A0)),
                        suffixIcon: Icon(Icons.search, color: Color(0xffA0A0A0)),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.newsEveryThingList.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: ListTile(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => NewsDetailsScreen(news: state.newsEveryThingList[index]),
                                  ),
                                );
                              },
                              leading: CircleAvatar(
                                backgroundImage: NetworkImage(state.newsEveryThingList[index].urlToImage),
                                radius: 20.r,
                              ),
                              title: Text(state.newsEveryThingList[index].title, maxLines: 1),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
