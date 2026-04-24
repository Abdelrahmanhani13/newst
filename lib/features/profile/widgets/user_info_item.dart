import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget buildListTile({
  required BuildContext context,
  required Widget leading,
  required String title,
  Widget? trailing,
  VoidCallback? onTap,
}) {
  final colorScheme = Theme.of(context).colorScheme;
  final textTheme = Theme.of(context).textTheme;

  return ListTile(
    onTap: onTap,
    contentPadding: EdgeInsets.zero,
    leading: leading,
    title: Text(
      title,
      style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, decoration: TextDecoration.none),
    ),
    trailing: trailing ?? Icon(Icons.arrow_forward_ios_rounded, size: 18.sp, color: colorScheme.onSurfaceVariant),
  );
}
