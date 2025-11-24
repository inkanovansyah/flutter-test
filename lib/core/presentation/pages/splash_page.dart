import 'package:apps/core/resources/app_colors.dart';
import 'package:apps/core/resources/app_routes.dart';
import 'package:apps/core/resources/app_strings.dart';
import 'package:apps/core/resources/app_values.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        context.go(AppRouter.loginRoutee);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// LOGO
            Image.asset(
              'assets/mandiri.png',
              height: AppSize.s8, // ganti angka hardcode
            ),

            SizedBox(height: AppMargin.m20),

            /// ILUSTRASI
            Image.asset(
              'assets/login.webp',
              height: AppSize.s30, // ganti angka hardcode
            ),

            SizedBox(height: AppMargin.m20),

            /// PROGRESS BAR
            Container(
              width: AppSize.s120,
              height: AppSize.s4,
              decoration: BoxDecoration(
                color: AppColors.inactiveColor,
                borderRadius: BorderRadius.circular(AppSize.s4),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: 0.6,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.secondaryText,
                      borderRadius: BorderRadius.circular(AppSize.s4),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: AppMargin.m20),

            /// OPTIONAL: pakai AppStrings
            Text(
              AppStrings.appTitle,
              style: TextStyle(
                color: AppColors.secondaryText,
                fontSize: AppSize.s16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
