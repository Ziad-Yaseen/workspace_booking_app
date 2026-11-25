import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class ReservationStatus extends StatelessWidget {
  const ReservationStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 8.w,
          height: 8.w,
          decoration: const BoxDecoration(
            color: Color(0xFF14B8A6),
            shape: BoxShape.circle,
          ),
        ),
        Gap(10.w),
        Text(
          'الحجز مفتوح دلوقتي',
          style: GoogleFonts.cairo(
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
            color: const Color(0xFF4FDBC8),
          ),
        ),
      ],
    );
  }
}
