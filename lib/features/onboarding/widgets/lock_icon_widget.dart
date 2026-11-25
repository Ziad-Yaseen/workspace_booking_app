import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LockIconWidget extends StatelessWidget {
  const LockIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 40.0, sigmaY: 40.0),
        child: Container(
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2)),
          child: Container(
            width: 64.w,
            height: 64.w,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: const [0.0, 0.5, 1.0],
                colors: [
                  Colors.white.withValues(alpha: 0.30),
                  Colors.white.withValues(alpha: 0.05),
                  Colors.white.withValues(alpha: 0.00),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF4FDBC8).withValues(alpha: 0.40),
                  offset: const Offset(0, 0),
                  blurRadius: 25,
                  spreadRadius: -5,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.40),
                  offset: const Offset(0, 20),
                  blurRadius: 25,
                  spreadRadius: -5,
                ),
                BoxShadow(
                  color: Color(0xFF4FDBC8).withValues(alpha: 0.40),
                  offset: const Offset(0, 00),
                  blurRadius: 25,
                  spreadRadius: -5,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.40),
                  offset: const Offset(0, 8),
                  blurRadius: 10,
                  spreadRadius: -6,
                ),
              ],
              borderRadius: BorderRadius.circular(22.r),
            ),
            child: Center(
              child: Icon(
                Icons.lock,
                color: const Color(0xFF4FDBC8),
                size: 26.sp,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
