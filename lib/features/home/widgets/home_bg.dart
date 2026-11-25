import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeBG extends StatelessWidget {
  const HomeBG({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 82,
          top: 777.91,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 90.0, sigmaY: 90.0),
            child: Container(
              width: 300.w,
              height: 300.w,
              decoration: BoxDecoration(
                color: Color(0xFF8B5CF6).withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),

        Positioned(
          left: -80,
          top: 406.63,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 90.0, sigmaY: 90.0),
            child: Container(
              width: 280.w,
              height: 280.w,
              decoration: BoxDecoration(
                color: Color(0xFF38BDF8).withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),

        Positioned(
          left: 134,
          top: -48,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 90.0, sigmaY: 90.0),
            child: Container(
              width: 320.w,
              height: 320.w,
              decoration: BoxDecoration(
                color: Color(0xFF14B8A6).withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),

        Positioned(
          left: 270,
          top: 104,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 40.0, sigmaY: 40.0),
            child: Container(
              width: 112.w,
              height: 112.w,
              decoration: BoxDecoration(
                color: Color(0xFF4FDBC8).withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),

        Positioned(
          left: -8,
          top: 336,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 40.0, sigmaY: 40.0),
            child: Container(
              width: 96.w,
              height: 96.w,
              decoration: BoxDecoration(
                color: Color(0xFF7BD0FF).withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),

        child,
      ],
    );
  }
}
