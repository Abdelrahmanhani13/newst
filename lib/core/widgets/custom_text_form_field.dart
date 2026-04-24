import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_sizes.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.validator,
    required this.textTitle,
    this.maxLines,
    this.obscureText,
    this.suffixIcon,
  });

  final TextEditingController controller;
  final String hintText;
  final String? Function(String?)? validator;
  final String textTitle;
  final int? maxLines;
  final bool? obscureText;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          textTitle,
          style: TextStyle(fontSize: AppSizes.fs16, fontWeight: FontWeight.w400, color: const Color(0xff141414)),
        ),
        SizedBox(height: AppSizes.spaceSmall),
        TextFormField(
          obscureText: obscureText ?? false,
          validator: validator,
          controller: controller,
          cursorColor: Colors.white,
          maxLines: maxLines ?? 1,
          decoration: InputDecoration(isDense: true, hintText: hintText, suffixIcon: suffixIcon),
        ),
      ],
    );
  }
}
