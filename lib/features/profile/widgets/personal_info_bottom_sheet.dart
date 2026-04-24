import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/widgets/custom_text_form_field.dart';
import 'package:news_app/features/profile/controller/user_cubit.dart';

class PersonalInfoBottomSheet extends StatelessWidget {
  const PersonalInfoBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<UserCubit>();

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xfff5f5f5),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppSizes.r16),
              topRight: Radius.circular(AppSizes.r16),
            ),
          ),
          padding: const EdgeInsets.all(16.0),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: AppSizes.h4,
                    width: AppSizes.w32,
                    decoration: BoxDecoration(color: const Color(0xff363636), borderRadius: BorderRadius.circular(100)),
                  ),
                ),
                SizedBox(height: AppSizes.h24),
                CustomTextField(controller: cubit.nameController, hintText: 'username', textTitle: 'UserName'),
                SizedBox(height: AppSizes.spaceMedium),
                CustomTextField(controller: cubit.emailController, hintText: 'usama@gmail.com', textTitle: 'Email'),
                SizedBox(height: AppSizes.h24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      cubit.updateProfile(name: cubit.nameController.text, email: cubit.emailController.text);
                      Navigator.pop(context);
                    },
                    child: const Text('Save'),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
