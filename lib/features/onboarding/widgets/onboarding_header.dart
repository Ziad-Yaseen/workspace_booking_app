import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/features/onboarding/widgets/lock_icon_widget.dart';

class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        LockIconWidget(),
        Gap(16.h),
        Text(
          'ادخل بياناتك مرة واحدة بس',
          style: GoogleFonts.cairo(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        Gap(8.h),
        Text(
          'هتتخزن مشفرة على موبايلك ومش بتتبعت لأي حد غير فورم الحجز نفسه لما تدوس احجز.',
          style: GoogleFonts.cairo(
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
          ),
        ),
      ],
    );
  }
}
