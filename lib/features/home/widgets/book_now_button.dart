import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

enum BookButtonStyle { active, disabled, done }

class BookNowButton extends StatelessWidget {
  const BookNowButton({
    super.key,
    required this.onPressed,
    this.label = 'احجز دلوقتي',
    this.icon = Icons.calendar_month,
    this.style = BookButtonStyle.active,
    this.loading = false,
  });

  final VoidCallback? onPressed;
  final String label;
  final IconData icon;
  final BookButtonStyle style;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final isActive = style == BookButtonStyle.active;
    final fg = switch (style) {
      BookButtonStyle.active => Colors.white,
      BookButtonStyle.disabled => const Color(0xFF859490),
      BookButtonStyle.done => const Color(0xFF4FDBC8),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: isActive
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF0E9E90),
                    Color(0xFF0B8378),
                    Color(0xFF0F766E),
                  ],
                )
              : null,
          color: switch (style) {
            BookButtonStyle.active => null,
            BookButtonStyle.disabled => Colors.white.withValues(alpha: 0.06),
            BookButtonStyle.done => const Color(
              0xFF14B8A6,
            ).withValues(alpha: 0.15),
          },
          borderRadius: BorderRadius.circular(9999),
          border: Border(
            top: BorderSide(
              color: Colors.white.withValues(alpha: isActive ? 0.35 : 0.08),
            ),
          ),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: const Color(0xFF14B8A6).withValues(alpha: 0.4),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                  ),
                ]
              : null,
        ),
        child: ElevatedButton(
          onPressed: (isActive && !loading) ? onPressed : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            disabledBackgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            padding: const EdgeInsets.all(18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(9999),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (loading)
                SizedBox(
                  width: 20.sp,
                  height: 20.sp,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                )
              else
                Icon(icon, color: fg, size: 22.sp),
              Gap(12.w),
              Text(
                label,
                style: GoogleFonts.cairo(
                  color: fg,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (isActive && !loading) ...[
                Gap(12.w),
                Icon(Icons.arrow_forward_ios_rounded, color: fg, size: 20.sp),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
