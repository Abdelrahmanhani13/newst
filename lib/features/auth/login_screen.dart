import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/core/widgets/custom_text_form_field.dart';
import 'package:news_app/features/auth/register_screen.dart';
import 'package:news_app/features/main/main_screen.dart';
import 'package:news_app/features/profile/controller/user_cubit.dart';
import 'package:news_app/features/profile/controller/user_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<UserCubit, UserState>(
      listener: (context, state) {
        if (state is UserLoaded && state.isLoggedIn) {
          context.read<UserCubit>().clearLoginFields();
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainScreen()));
        } else if (state is UserError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          final cubit = context.read<UserCubit>();
          final bool isVisible = state is UserLoaded ? state.isLoginPasswordVisible : false;

          return Scaffold(
            body: Container(
              height: double.infinity,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(fit: BoxFit.cover, image: AssetImage('assets/images/background_image.png')),
              ),
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(AppSizes.paddingRegular),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSizes.paddingLoginVertical),
                    child: Form(
                      key: cubit.loginFormKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(child: Image.asset('assets/images/newst.png', height: AppSizes.logoHeight)),
                          SizedBox(height: AppSizes.spaceXLarge),
                          Text(
                            'Welcome to Newts',
                            style: TextStyle(fontSize: AppSizes.fs20, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(height: AppSizes.spaceRegular),
                          CustomTextField(
                            controller: cubit.loginEmailController,
                            hintText: 'usama@gmail.com',
                            textTitle: 'Email',
                            validator: (value) {
                              if (value == null || value.isEmpty) return "Email is required";
                              if (!cubit.emailRegex.hasMatch(value)) return "Enter a valid email";
                              return null;
                            },
                          ),
                          SizedBox(height: AppSizes.spaceMedium),
                          CustomTextField(
                            controller: cubit.loginPasswordController,
                            hintText: '*************',
                            textTitle: 'Password',
                            obscureText: !isVisible,
                            validator: (value) {
                              if (value == null || value.isEmpty) return "Password is required";
                              if (!cubit.passwordRegex.hasMatch(value)) {
                                return "Password must be 8+ chars, include upper, lower, number & symbol";
                              }
                              return null;
                            },
                            suffixIcon: IconButton(
                              onPressed: () => cubit.toggleLoginPasswordVisibility(),
                              icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off),
                            ),
                          ),
                          SizedBox(height: AppSizes.spaceLarge),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                if (cubit.validateLogin()) {
                                  cubit.loginUser();
                                }
                              },
                              child: const Text('Sign In'),
                            ),
                          ),
                          SizedBox(height: AppSizes.spaceXLarge),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Don\'t have an account ?',
                                style: TextStyle(fontSize: AppSizes.fs14, color: const Color(0xff141414)),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(builder: (context) => const RegisterScreen()),
                                  );
                                },
                                child: Text(
                                  'Sign Up',
                                  style: TextStyle(fontSize: AppSizes.fs14, color: AppColors.primaryColor),
                                ),
                              ),
                            ],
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
