import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/features/onboarding/widgets/card_widget.dart';
import 'package:workspace_booking/features/onboarding/widgets/circle_icon_container.dart';
import 'package:workspace_booking/features/onboarding/widgets/text_field_label.dart';

class StudyData extends StatelessWidget {
  const StudyData({super.key});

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
                icon: Icons.school_outlined,
              ),
              Gap(8.w),
              Text(
                'بيانات الدراسة',
                style: GoogleFonts.cairo(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Gap(16.h),
          Row(
            children: [
              Expanded(
                child: TextFieldLabel(label: 'السن', hint: ''),
              ),
              Gap(12.w),
              Expanded(
                child: TextFieldLabel(label: 'النوع', hint: ''),
              ),
            ],
          ),
          Gap(14.h),
          TextFieldLabel(label: 'الدرجة العلمية', hint: ''),
          Gap(14.h),
          TextFieldLabel(label: 'الكلية', hint: ''),
          Gap(14.h),
          TextFieldLabel(label: 'المحافظة', hint: ''),
        ],
      ),
    );
  }
}
