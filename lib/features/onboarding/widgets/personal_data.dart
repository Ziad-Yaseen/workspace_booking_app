import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/features/onboarding/widgets/card_widget.dart';
import 'package:workspace_booking/features/onboarding/widgets/circle_icon_container.dart';
import 'package:workspace_booking/features/onboarding/widgets/text_field_label.dart';

class PersonalDataWidget extends StatelessWidget {
  const PersonalDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CardWidget(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            children: [
              CircleIconContainer(
                color: Color(0xFF4FDBC8),
                icon: Icons.person_outlined,
              ),
              Gap(8.w),
              Text(
                'بياناتك الشخصية',
                style: GoogleFonts.cairo(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Gap(16.h),
          TextFieldLabel(label: 'الاسم بالعربي', hint: 'اسمك بالكامل بالعربي'),
          Gap(16.h),
          TextFieldLabel(
            label: 'Name in English',
            hint: 'Your full name',
            textAlign: TextAlign.end,
          ),
          Gap(16.h),
          TextFieldLabel(
            label: 'رقم الموبايل (واتساب)',
            hint: '01012345678',
            keyboardType: TextInputType.phone,
            textAlign: TextAlign.end,
            suffixIcon: Icons.phone_android,
          ),
          Gap(16.h),
          TextFieldLabel(
            label: 'رقم الـ ID',
            hint: 'رقم البطاقة أو الكارنيه',
            keyboardType: TextInputType.phone,
            textAlign: TextAlign.end,
            suffixIcon: Icons.badge_outlined,
          ),
          Gap(16.h),
          TextFieldLabel(
            label: 'الإيميل',
            hint: 'name@example.com',
            keyboardType: TextInputType.emailAddress,
            textAlign: TextAlign.end,
            suffixIcon: Icons.email_outlined,
          ),
        ],
      ),
    );
  }
}
