import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class AvailableTimeWidget extends StatelessWidget {
  const AvailableTimeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        children: [
          Icon(Icons.access_time, color: Color(0xFF71F8E4), size: 12.sp),
          Gap(4.w),
          Text(
            'متاح 24 ساعة',
            style: GoogleFonts.cairo(
              fontSize: 12.sp,
              color: const Color(0xFF71F8E4),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
