import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/core/routes/route_names.dart';
import 'package:workspace_booking/features/splash/widgets/app_logo_container.dart';
import 'package:workspace_booking/features/splash/widgets/custom_spinner.dart';
import 'package:workspace_booking/features/splash/widgets/splash_background_widget.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  void _navigateToNextScreen() {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        context.go(RouteNames.onboarding, extra: false);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  @override
  Widget build(BuildContext context) {
    return SplashBackgroundWidget(
      child: Center(
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Spacer(),
            AppLogoContainer(),
            Gap(24.h),
            Text(
              'Workspace Booking',
              style: GoogleFonts.inter(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
            Gap(8.h),
            Text(
              'احجز مكانك بضغطة واحدة',
              style: GoogleFonts.cairo(
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            Spacer(),
            CustomSpinner(),
            Gap(40.h),
          ],
        ),
      ),
    );
  }
}
