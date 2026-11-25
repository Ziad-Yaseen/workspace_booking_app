import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/features/onboarding/widgets/app_dropdown_widget.dart';

class DropdownMenuLabel extends StatelessWidget {
  const DropdownMenuLabel({
    super.key,
    required this.label,
    required this.items,
    required this.onChanged,
    required this.value,
    this.validator,
  });
  final String label;
  final String? value;
  final List<String> items;
  final ValueChanged<String> onChanged;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.cairo(
            fontWeight: FontWeight.w400,
            fontSize: 12.sp,
          ),
        ),
        Gap(8.h),
        AppDropdownWidget(
          items: items,
          label: label,
          onChanged: onChanged,
          value: value,
        ),
      ],
    );
  }
}
