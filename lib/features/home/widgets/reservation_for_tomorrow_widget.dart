import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class ReservationForTomorrowWidget extends StatelessWidget {
  const ReservationForTomorrowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFF7BD0FF),
          ),
        ),
        Gap(6.w),
        Text(
          'الحجز لبكرة',
          style: GoogleFonts.cairo(
            fontWeight: FontWeight.w400,
            fontSize: 12.sp,
            color: const Color(0xFFBBCAC6),
          ),
        ),
      ],
    );
  }
}
