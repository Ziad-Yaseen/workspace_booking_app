import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingBackground extends StatelessWidget {
  const OnboardingBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            left: 150,
            top: -80,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 90.0, sigmaY: 90.0),
              child: Container(
                width: 320.w,
                height: 320.w,
                decoration: BoxDecoration(
                  color: Color(0xFF14B8A6).withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),

          Positioned(
            left: -96,
            top: 259.98,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 90.0, sigmaY: 90.0),
              child: Container(
                width: 320.w,
                height: 320.w,
                decoration: BoxDecoration(
                  color: Color(0xFF38BDF8).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
