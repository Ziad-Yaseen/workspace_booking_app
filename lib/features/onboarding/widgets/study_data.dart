import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/features/onboarding/widgets/card_widget.dart';
import 'package:workspace_booking/features/onboarding/widgets/circle_icon_container.dart';
import 'package:workspace_booking/features/onboarding/widgets/dropdown_menu_label.dart';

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
                child: DropdownMenuLabel(
                  items: ['item1', 'item2', 'item3'],
                  label: 'السن',
                  onChanged: (value) {},
                  value: 'item1',
                ),
              ),
              Gap(12.w),
              Expanded(
                child: DropdownMenuLabel(
                  items: ['male', 'female'],
                  label: 'النوع',
                  onChanged: (value) {},
                  value: 'male',
                ),
              ),
            ],
          ),
          Gap(14.h),
          DropdownMenuLabel(
            items: ['item1', 'item2', 'item3'],
            label: 'الدرجة العلمية',
            onChanged: (value) {},
            value: 'item1',
          ),
          Gap(14.h),
          DropdownMenuLabel(
            items: ['item1', 'item2', 'item3'],
            label: 'الكلية',
            onChanged: (value) {},
            value: 'item1',
          ),
          Gap(14.h),
          DropdownMenuLabel(
            items: ['item1', 'item2', 'item3'],
            label: 'المحافظة',
            onChanged: (value) {},
            value: 'item1',
          ),
        ],
      ),
    );
  }
}
