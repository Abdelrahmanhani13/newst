import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class AppSizes {
  static double get fs12 => 12.sp;

  static double get fs13 => 13.sp;

  static double get fs14 => 14.sp;

  static double get fs16 => 16.sp;

  static double get fs20 => 20.sp;

  /// 4 h — micro gap (below logo vector, between title and author)
  static double get spaceXXSmall => 4.h;

  /// 6 h — small gap (category underline indicator gap)
  static double get spaceXSmall => 6.h;

  /// 8 h — tight spacing (between label and text field, shimmer rows)
  static double get spaceSmall => 8.h;

  /// 12 h — standard internal spacing
  static double get spaceMedium => 12.h;

  /// 16 h — section spacing (between form fields header and first field)
  static double get spaceRegular => 16.h;

  /// 20 h — button top margin
  static double get spaceLarge => 20.h;

  /// 24 h — section separator (below logo, below button)
  static double get spaceXLarge => 24.h;

  /// 30 h — onboarding vertical padding top
  static double get spaceXXLarge => 30.h;

  /// 112 h — large gap above button on onboarding screen
  static double get spaceOnBoardingBottom => 112.h;

  /// 16 w — gap between author avatar and date in trending cards
  static double get spaceAuthorDateGap => 16.w;

  // ─────────────────────────────────────────────────────────────────────────
  // PADDING
  // ─────────────────────────────────────────────────────────────────────────

  /// 8 r — small symmetric padding
  static double get paddingSmall => 8.r;

  /// 10 h — news list item vertical padding
  static double get paddingNewsCardVertical => 10.h;

  /// 12 r — category item right padding, trending card internal padding
  static double get paddingMedium => 12.r;

  /// 16 r — standard screen horizontal padding
  static double get paddingRegular => 16.r;

  /// 24 r — error message padding, large content padding
  static double get paddingLarge => 24.r;

  /// 160 h — login screen large vertical padding
  static double get paddingLoginVertical => 160.h;

  /// 88 h — register screen large vertical padding
  static double get paddingRegisterVertical => 88.h;

  // ─────────────────────────────────────────────────────────────────────────
  // BORDER RADIUS
  // ─────────────────────────────────────────────────────────────────────────

  /// 2 r — category selected indicator radius
  static double get radiusXSmall => 2.r;

  /// 4 r — shimmer placeholder radius, small tag radius
  static double get radiusSmall => 4.r;

  /// 8 r — image clip radius (news card), shimmer image
  static double get radiusMedium => 8.r;

  /// 12 r — trending news card clip radius
  static double get radiusLarge => 12.r;

  // ─────────────────────────────────────────────────────────────────────────
  // AVATAR & ICON
  // ─────────────────────────────────────────────────────────────────────────

  /// 10 r — small author circle avatar radius
  static double get avatarRadiusSmall => 10.r;

  /// 20 r — bookmark icon size in news card
  static double get iconSizeMedium => 20.r;

  // ─────────────────────────────────────────────────────────────────────────
  // NEWS CARD
  // ─────────────────────────────────────────────────────────────────────────

  /// 80 h — news card thumbnail height
  static double get newsCardImageHeight => 80.h;

  /// 120 w — news card thumbnail width
  static double get newsCardImageWidth => 120.w;

  // ─────────────────────────────────────────────────────────────────────────
  // TRENDING NEWS SECTION
  // ─────────────────────────────────────────────────────────────────────────

  /// 285 h — total height of the trending news hero section
  static double get trendingNewsSectionHeight => 285.h;

  /// 70 h — top offset for the overlay content in trending section
  static double get trendingNewsTopOffset => 70.h;

  /// 140 h — height of the horizontal trending news list
  static double get trendingNewsListHeight => 140.h;

  /// 139 h — individual trending news card height
  static double get trendingNewsCardHeight => 139.h;

  /// 235 w — individual trending news card width
  static double get trendingNewsCardWidth => 235.w;

  // ─────────────────────────────────────────────────────────────────────────
  // CATEGORY LIST
  // ─────────────────────────────────────────────────────────────────────────

  /// 30 h — home screen category horizontal list height
  static double get categoryListHeight => 30.h;

  /// 42 h — "View All" screen category horizontal list height
  static double get categoryViewAllListHeight => 42.h;

  /// 3 h — selected category underline indicator height (View All screen)
  static double get categoryIndicatorHeight => 3.h;

  /// 24 w — selected category underline indicator width (View All screen)
  static double get categoryIndicatorWidth => 24.w;

  /// 4 h — selected category underline indicator height (Home screen)
  static double get categoryIndicatorHeightHome => 4.h;

  // ─────────────────────────────────────────────────────────────────────────
  // AUTH SCREENS
  // ─────────────────────────────────────────────────────────────────────────

  /// 45 h — app logo image height on auth screens
  static double get logoHeight => 45.h;

  // ─────────────────────────────────────────────────────────────────────────
  // SHIMMER PLACEHOLDERS
  // ─────────────────────────────────────────────────────────────────────────

  /// 16 h — shimmer title line height
  static double get shimmerTitleLineHeight => 16.h;

  /// 80 w — shimmer short second title line width
  static double get shimmerShortLineWidth => 80.w;

  /// 13 h — shimmer author line height
  static double get shimmerAuthorLineHeight => 13.h;

  /// 12 h — shimmer date line height
  static double get shimmerDateLineHeight => 12.h;

  /// 70 w — shimmer date line width
  static double get shimmerDateLineWidth => 70.w;

  static double get p4 => 4.w;
  static double get p8 => 8.w;
  static double get p12 => 12.w;
  static double get p16 => 16.w;
  static double get p20 => 20.w;
  static double get p24 => 24.w;
  static double get p32 => 32.w;

  // Heights (Height based)
  static double get h4 => 4.h;
  static double get h8 => 8.h;
  static double get h12 => 12.h;
  static double get h16 => 16.h;
  static double get h20 => 20.h;
  static double get h24 => 24.h;
  static double get h28 => 28.h;
  static double get h32 => 32.h;
  static double get h40 => 40.h;
  static double get h48 => 48.h;
  static double get h64 => 64.h;
  static double get h108 => 108.h;

  // Widths (Width based)
  static double get w4 => 4.w;
  static double get w8 => 8.w;
  static double get w12 => 12.w;
  static double get w16 => 16.w;
  static double get w20 => 20.w;
  static double get w24 => 24.w;
  static double get w32 => 32.w;
  static double get w48 => 48.w;

  // Border Radius (Radius based)
  static double get r4 => 4.r;
  static double get r8 => 8.r;
  static double get r12 => 12.r;
  static double get r16 => 16.r;
  static double get r20 => 20.r;
  static double get r24 => 24.r;
  static double get r100 => 100.r;

  // Fonts (Sp based)
  static double get fs18 => 18.sp;
  static double get fs24 => 24.sp;
  static double get fs32 => 32.sp;

  // Specific Elements mapped to sizes
  static double get logoTextGap => 8.w;
  static double get welcomeTextGap => 8.w;
  static double get subtitleFont => 14.sp;
  static double get buttonHeight => 48.h;
  static double get panaWidth => 342.w;
  static double get panaHeight => 342.h;
  static double get snackbarIconGap => 12.w;
  static double get snackbarHorizontalMargin => 16.w;
  static double get snackbarVerticalMargin => 24.h;
}
