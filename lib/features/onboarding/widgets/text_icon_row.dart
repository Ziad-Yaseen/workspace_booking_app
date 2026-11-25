import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class TextIconRow extends StatelessWidget {
  const TextIconRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.verified_user_outlined,
          size: 12.sp,
          color: Color(0xFF4FDBC8),
        ),
        Gap(8.w),

        Text(
          'التشفير مفعل محلياً بنظام AES-256',
          textDirection: TextDirection.rtl,
          style: GoogleFonts.cairo(
            color: Color(0xFFBBCAC6),
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
