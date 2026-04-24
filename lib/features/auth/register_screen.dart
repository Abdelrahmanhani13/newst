import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/widgets/custom_text_form_field.dart';
import 'package:news_app/features/main/main_screen.dart';
import 'package:news_app/features/profile/controller/user_cubit.dart';
import 'package:news_app/features/profile/controller/user_state.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<UserCubit, UserState>(
      listener: (context, state) {
        if (state is UserLoaded && state.isLoggedIn) {
          context.read<UserCubit>().clearRegisterFields();
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainScreen()));
        } else if (state is UserError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          final cubit = context.read<UserCubit>();
          final bool isPasswordVisible = state is UserLoaded ? state.isPasswordVisible : false;
          final bool isConfirmPasswordVisible = state is UserLoaded ? state.isConfirmPasswordVisible : false;

          return Scaffold(
            body: Container(
              height: double.infinity,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/images/background_image.png'), fit: BoxFit.cover),
              ),
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(AppSizes.paddingRegular),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSizes.paddingRegisterVertical),
                    child: Form(
                      key: cubit.registerFormKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(child: Image.asset('assets/images/newst.png', height: AppSizes.logoHeight)),
                          SizedBox(height: AppSizes.spaceXLarge),
                          Text(
                            'Create your account',
                            style: TextStyle(fontSize: AppSizes.fs20, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(height: AppSizes.spaceRegular),
                          CustomTextField(
                            controller: cubit.nameController,
                            hintText: 'username',
                            textTitle: 'UserName',
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Username is required";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: AppSizes.spaceMedium),
                          CustomTextField(
                            controller: cubit.emailController,
                            hintText: 'usama@gmail.com',
                            textTitle: 'Email',
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Email is required";
                              }
                              if (!cubit.emailRegex.hasMatch(value)) {
                                return "Enter a valid email";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: AppSizes.spaceMedium),
                          CustomTextField(
                            controller: cubit.passwordController,
                            hintText: '*************',
                            textTitle: 'Password',
                            obscureText: !isPasswordVisible,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Password is required";
                              }
                              if (!cubit.isSimplePasswordValid(value)) {
                                return "Password must be strong enough";
                              }
                              return null;
                            },
                            suffixIcon: IconButton(
                              onPressed: () => cubit.togglePasswordVisibility(),
                              icon: Icon(isPasswordVisible ? Icons.visibility : Icons.visibility_off),
                            ),
                          ),
                          SizedBox(height: AppSizes.spaceMedium),
                          CustomTextField(
                            controller: cubit.confirmPasswordController,
                            hintText: '*************',
                            textTitle: 'Confirm Password',
                            obscureText: !isConfirmPasswordVisible,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Confirm password is required";
                              }
                              if (value != cubit.passwordController.text) {
                                return "Passwords do not match";
                              }
                              return null;
                            },
                            suffixIcon: IconButton(
                              onPressed: () => cubit.toggleConfirmPasswordVisibility(),
                              icon: Icon(isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off),
                            ),
                          ),
                          SizedBox(height: AppSizes.spaceLarge),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                if (cubit.validateRegister()) {
                                  cubit.registerUser();
                                }
                              },
                              child: const Text('Sign Up'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
