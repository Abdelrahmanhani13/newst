import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/datasource/local_data/shared_prefs.dart';
import 'package:news_app/core/theme/light_theme.dart';
import 'package:news_app/features/bookmark/controller/bookmark_cubit.dart';
import 'package:news_app/features/profile/controller/user_cubit.dart';
import 'package:news_app/features/splash/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsService().init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => UserCubit()..checkLoginStatus()),
        BlocProvider(create: (_) => BookmarkCubit()..loadBookmarks()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // Design reference size (standard mobile canvas)
      designSize: const Size(360, 800),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(debugShowCheckedModeBanner: false, title: 'News App', theme: lightTheme, home: child);
      },
      child: const SplashScreen(),
    );
  }
}
