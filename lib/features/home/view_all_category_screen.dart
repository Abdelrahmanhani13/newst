import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/controller/home_cubit.dart';
import 'package:news_app/features/home/controller/home_state.dart';
import 'package:news_app/features/home/widgets/category_list.dart';
import 'package:news_app/features/home/widgets/news_list_view.dart';

class ViewAllCategoryScreen extends StatelessWidget {
  const ViewAllCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        return Scaffold(
          appBar: AppBar(
            title: const Text('All Categories'),
            backgroundColor: AppColors.primaryColor,
            centerTitle: true,
          ),
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Horizontal Category List
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingRegular),
                  child: SizedBox(
                    height: AppSizes.categoryViewAllListHeight,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        final bool isSelected = category == state.selectedCategory;

                        return Padding(
                          padding: EdgeInsets.only(right: AppSizes.paddingMedium),
                          child: GestureDetector(
                            onTap: () => cubit.updateSelectedCategory(category),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  category[0].toUpperCase() + category.substring(1),
                                  style: TextStyle(
                                    fontSize: AppSizes.fs16,
                                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                    color: isSelected ? AppColors.primaryColor : const Color(0xff363636),
                                  ),
                                ),
                                SizedBox(height: AppSizes.spaceXSmall),
                                if (isSelected)
                                  Container(
                                    height: AppSizes.categoryIndicatorHeight,
                                    width: AppSizes.categoryIndicatorWidth,
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryColor,
                                      borderRadius: BorderRadius.circular(AppSizes.radiusXSmall),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const Expanded(child: NewsListView()),
              ],
            ),
          ),
        );
      },
    );
  }
}
