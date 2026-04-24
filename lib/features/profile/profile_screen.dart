import 'dart:io';

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/auth/login_screen.dart';
import 'package:news_app/features/profile/controller/user_cubit.dart';
import 'package:news_app/features/profile/controller/user_state.dart';
import 'package:news_app/features/profile/widgets/personal_info_bottom_sheet.dart';
import 'package:news_app/features/profile/widgets/user_info_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, state) {
        final cubit = context.read<UserCubit>();
        final String? userName = state is UserLoaded ? state.userName : null;
        final String? email = state is UserLoaded ? state.email : null;
        final String? imagePath = state is UserLoaded ? state.imagePath : null;
        final String? country = state is UserLoaded ? state.country : null;
        final String countryFlag = state is UserLoaded ? state.countryFlag : '🏳️';

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.p20, vertical: AppSizes.h16),
              child: Column(
                children: [
                  SizedBox(height: AppSizes.h20),
                  Text(
                    'My Profile',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: AppSizes.h20),
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Builder(
                        builder: (context) {
                          if (imagePath != null && imagePath.isNotEmpty) {
                            final file = File(imagePath);
                            if (file.existsSync()) {
                              return CircleAvatar(radius: 65.r, backgroundImage: FileImage(file));
                            }
                          }
                          return CircleAvatar(
                            radius: 65.r,
                            backgroundColor: Colors.grey[300],
                            child: Icon(Icons.person, size: 60.r, color: Colors.grey[600]),
                          );
                        },
                      ),
                      GestureDetector(
                        onTap: () => _showImageSourceDialog(context),
                        child: Container(
                          height: 36.w,
                          width: 36.w,
                          decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.transparent),
                          child: Icon(Icons.camera_alt_rounded, color: AppColors.primaryColor, size: AppSizes.r20),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.h20),
                  Text(
                    userName ?? 'User',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w500, decoration: TextDecoration.none),
                  ),
                  SizedBox(height: AppSizes.h40),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Profile Info',
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, decoration: TextDecoration.none),
                    ),
                  ),
                  SizedBox(height: AppSizes.h12),
                  buildListTile(
                    context: context,
                    leading: Icon(Icons.person_rounded, size: 26.sp),
                    title: 'Personal Info',
                    onTap: () {
                      cubit.nameController.text = userName ?? '';
                      cubit.emailController.text = email ?? '';
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => const PersonalInfoBottomSheet(),
                      );
                    },
                  ),
                  buildListTile(
                    context: context,
                    leading: Icon(Icons.language_rounded, size: 26.sp),
                    title: 'Language',
                    onTap: () {},
                  ),
                  buildListTile(
                    context: context,
                    leading: Text(countryFlag, style: TextStyle(fontSize: 26.sp)),
                    title: country ?? 'Country',
                    onTap: () {
                      showCountryPicker(
                        context: context,
                        onSelect: (Country country) {
                          cubit.selectCountry(country.name, country.countryCode);
                        },
                      );
                    },
                  ),
                  buildListTile(
                    context: context,
                    leading: Icon(Icons.description_rounded, size: 26.sp),
                    title: 'Terms and Conditions',
                    onTap: () {},
                  ),
                  Divider(color: Theme.of(context).colorScheme.outlineVariant, height: AppSizes.h32),
                  buildListTile(
                    context: context,
                    leading: Icon(Icons.logout_rounded, size: 26.sp),
                    title: 'Log Out',
                    onTap: () async {
                      await cubit.logout();
                      if (context.mounted) {
                        Navigator.of(
                          context,
                        ).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showImageSourceDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Take Photo'),
              onTap: () {
                Navigator.pop(ctx);
                context.read<UserCubit>().pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(ctx);
                context.read<UserCubit>().pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }
}
