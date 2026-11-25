import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/features/home/widgets/reservation_for_tomorrow_widget.dart';

class ReservationDetails extends StatelessWidget {
  const ReservationDetails({
    super.key,
    required this.month,
    required this.dayNumber,
    required this.dayName,
  });
  final String month;
  final String dayNumber;
  final String dayName;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24.r),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 22,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF14B8A6).withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(24.r),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF14B8A6).withValues(alpha: 0.3),
                      offset: const Offset(0, 6),
                      blurRadius: 20,
                      spreadRadius: 0,
                    ),
                    BoxShadow(
                      offset: const Offset(0, 1),
                      blurRadius: 0,
                      spreadRadius: 0,
                      color: Colors.white.withValues(alpha: 0.02),
                    ),
                  ],
                  border: Border(
                    top: BorderSide(
                      color: Colors.white.withValues(alpha: 0.25),
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      month,
                      style: GoogleFonts.cairo(
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                        fontSize: 12.sp,
                        color: const Color(0xFF4FDBC8),
                      ),
                    ),
                    // Gap(0.h),
                    Text(
                      dayNumber,
                      style: GoogleFonts.cairo(
                        fontWeight: FontWeight.w800,
                        fontSize: 34.sp,
                        color: const Color(0xFFF4FBFA),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Gap(16.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(16.h),
              Text(
                dayName,
                style: GoogleFonts.cairo(
                  fontWeight: FontWeight.w800,
                  fontSize: 34.sp,
                  letterSpacing: -0.85,
                  color: const Color(0xFFF4FBFA),
                ),
              ),
              Gap(4.h),
              const ReservationForTomorrowWidget(),
            ],
          ),
        ],
      ),
    );
  }
}
