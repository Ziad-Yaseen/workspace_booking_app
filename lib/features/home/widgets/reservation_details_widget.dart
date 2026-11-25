import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/features/home/widgets/available_time_widget.dart';
import 'package:workspace_booking/features/home/widgets/reservation_details.dart';

class ReservationDetailsWidget extends StatelessWidget {
  const ReservationDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(32.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32.r),
              color: Colors.white.withValues(alpha: 0.01),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 1),
                  blurRadius: 0,
                  spreadRadius: 0,
                  color: Colors.white.withValues(alpha: 0.10),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  offset: const Offset(0, 16),
                  blurRadius: 40,
                  spreadRadius: 0,
                ),
              ],
              border: Border(
                top: BorderSide(color: Colors.white.withValues(alpha: 0.25)),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      'حجز يوم',
                      style: GoogleFonts.cairo(
                        color: const Color(0xFFBBCAC6),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const Spacer(),
                    const AvailableTimeWidget(),
                  ],
                ),
                Gap(12.h),
                const ReservationDetails(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
