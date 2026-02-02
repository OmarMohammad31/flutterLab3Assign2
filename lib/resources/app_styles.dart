import 'package:flutter/material.dart';
import 'app_colors.dart';

// Text Styles
class AppTextStyles {
  AppTextStyles._();

  static const TextStyle appBarTitleStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle productNameStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryTextColor,
  );

  static const TextStyle productPriceStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.priceTextColor,
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static const TextStyle buttonTextLargeStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle cartItemNameStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryTextColor,
  );

  static const TextStyle totalLabelStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryTextColor,
  );

  static const TextStyle totalPriceStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.priceTextColor,
  );

  static const TextStyle emptyCartStyle = TextStyle(
    fontSize: 20,
    color: AppColors.secondaryTextColor,
  );

  static const TextStyle badgeCountStyle = TextStyle(
    color: Colors.white,
    fontSize: 10,
    fontWeight: FontWeight.bold,
  );
}

// Decorations
class AppDecorations {
  AppDecorations._();

  static BoxDecoration productCardDecoration = BoxDecoration(
    color: AppColors.cardBackgroundColor,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: AppColors.shadowColor,
        blurRadius: 5,
      ),
    ],
  );

  static BoxDecoration cartItemCardDecoration = BoxDecoration(
    color: AppColors.cardBackgroundColor,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: AppColors.borderColor),
  );

  static const BoxDecoration favoriteButtonDecoration = BoxDecoration(
    color: Colors.white,
    shape: BoxShape.circle,
  );

  static const BoxDecoration badgeDecoration = BoxDecoration(
    color: AppColors.badgeColor,
    shape: BoxShape.circle,
  );

  static BoxDecoration summaryContainerDecoration = BoxDecoration(
    color: Colors.white,
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.3),
        blurRadius: 10,
      ),
    ],
  );
}

// Button Styles
class AppButtonStyles {
  AppButtonStyles._();

  static ButtonStyle addButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColors.addButtonColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );

  static ButtonStyle checkoutButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColors.checkoutButtonColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  );
}

// Spacing
class AppSpacing {
  AppSpacing._();

  static const double smallSpacing = 8.0;
  static const double mediumSpacing = 16.0;
  static const double largeSpacing = 24.0;

  static const EdgeInsets defaultPadding = EdgeInsets.all(16);
  static const EdgeInsets smallPadding = EdgeInsets.all(8);
  static const EdgeInsets cardPadding = EdgeInsets.all(12);
}

// Sizes
class AppSizes {
  AppSizes._();

  static const double productImageHeight = 120.0;
  static const double cartImageSize = 80.0;
  static const double iconSize = 20.0;
  static const double largeIconSize = 50.0;
  static const double buttonHeight = 50.0;
  static const double badgeSize = 16.0;
}