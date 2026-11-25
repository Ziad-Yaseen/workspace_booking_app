import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashBackgroundWidget extends StatelessWidget {
  const SplashBackgroundWidget({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            Positioned(
              top: -83.41,
              right: -90.3,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 90.0, sigmaY: 90.0),
                child: Container(
                  width: 420.w,
                  height: 420.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF14B8A6).withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),

            Positioned(
              top: 186.67,
              left: -171,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 90.0, sigmaY: 90.0),
                child: Container(
                  width: 420.w,
                  height: 420.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF38BDF8).withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),

            Positioned(
              top: 465.19,
              left: 82.5,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 90.0, sigmaY: 90.0),
                child: Container(
                  width: 420.w,
                  height: 420.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF8B5CF6).withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),

            child,
          ],
        ),
      ),
    );
  }
}
