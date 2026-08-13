import 'package:flutter/material.dart';
import 'app_color.dart';

class AppTextStyle {
  // ==================== Light Text Styles ====================

  // العنوان الرئيسي (مثل: John Safwat)
  static const TextStyle lightHeader = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.lightOnSurface,
  ); static const TextStyle headline = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,

  );

  // النص الفرعي (مثل: Welcome Back ✨)
  static const TextStyle lightSubHeader = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.lightSecondary,
  );

  // عناوين البطاقات (مثل: Birthday, Meeting)
  static const TextStyle lightCardTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.lightOnSurface,
  );

  // وصف البطاقة/المحتوى
  static const TextStyle lightCardSubtitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.lightOnSurface,
  );

  // نص الأزرار (مثل: All, Sport, Birthday)
  static const TextStyle lightButtonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.lightOnPrimary,
  );

  // نص التواريخ داخل البطاقات (مثل: 21 Jan)
  static const TextStyle lightDateText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.lightPrimary,
  );

  // ==================== Dark Text Styles ====================

  // العنوان الرئيسي في الوضع الداكن
  static const TextStyle darkHeader = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.darkOnSurface,
  );

  // النص الفرعي في الوضع الداكن
  static const TextStyle darkSubHeader = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Color(0xFF9E9E9E), // رمادي فاتح يتناسب مع الخلفية الداكنة
  );

  // عناوين البطاقات في الوضع الداكن
  static const TextStyle darkCardTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.darkOnSurface,
  );

  // وصف البطاقة/المحتوى في الوضع الداكن
  static const TextStyle darkCardSubtitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.darkOnSurface,
  );

  // نص الأزرار في الوضع الداكن
  static const TextStyle darkButtonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.darkOnPrimary,
  );

  // نص التواريخ في الوضع الداكن
  static const TextStyle darkDateText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.darkPrimary,
  );
}