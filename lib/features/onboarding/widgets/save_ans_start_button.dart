import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SaveAndStartButton extends StatelessWidget {
  const SaveAndStartButton({
    super.key,
    required this.onPressed,
    this.isEdit = false,
  });

  final VoidCallback onPressed;
  final bool isEdit;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9999.r),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF0E9E90), Color(0xFF0B8378), Color(0xFF0F766E)],
          stops: [0.0, 0.5, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF14B8A6).withValues(alpha: 0.2),
            blurRadius: 15,
            spreadRadius: -3,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: const Color(0xFF14B8A6).withValues(alpha: 0.2),
            blurRadius: 6,
            spreadRadius: -4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          fixedSize: Size(350.w, 54.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(9999.r),
          ),
        ),
        iconAlignment: IconAlignment.end,
        icon: Icon(
          isEdit ? Icons.check : Icons.arrow_forward_ios_rounded,
          color: Colors.white,
          size: 24,
        ),
        label: Text(
          isEdit ? 'حفظ التعديلات' : 'حفظ وابدأ',
          style: GoogleFonts.cairo(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
