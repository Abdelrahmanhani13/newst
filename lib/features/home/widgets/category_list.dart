import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/controller/home_cubit.dart';
import 'package:news_app/features/home/controller/home_state.dart';
import 'package:news_app/features/home/view_all_category_screen.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (BuildContext context, state) {
        final cubit = context.read<HomeCubit>();
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingSmall),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingSmall),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Categories ',
                      style: TextStyle(
                        fontSize: AppSizes.fs16,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xff141414),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                BlocProvider.value(value: cubit, child: const ViewAllCategoryScreen()),
                          ),
                        );
                      },
                      child: Text(
                        'View all',
                        style: TextStyle(
                          fontSize: AppSizes.fs14,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff141414),
                          decoration: TextDecoration.underline,
                          decorationColor: const Color(0xff141414),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppSizes.spaceMedium),
              SizedBox(
                height: AppSizes.categoryListHeight,
                child: ListView.builder(
                  itemCount: categories.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    bool isSelected = categories[index] == state.selectedCategory;
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingSmall),
                      child: GestureDetector(
                        onTap: () {
                          cubit.updateSelectedCategory(categories[index]);
                        },
                        child: IntrinsicWidth(
                          child: Column(
                            children: [
                              Text(
                                categories[index][0].toUpperCase() + categories[index].substring(1),
                                style: TextStyle(
                                  fontSize: AppSizes.fs16,
                                  color: isSelected ? AppColors.primaryColor : const Color(0xff363636),
                                ),
                              ),
                              if (isSelected)
                                Container(height: AppSizes.categoryIndicatorHeightHome, color: AppColors.primaryColor),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

List<String> categories = ["business", "entertainment", "general", "health", "science", "sports", "technology"];
