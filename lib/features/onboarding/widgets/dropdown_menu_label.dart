import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/features/onboarding/widgets/app_dropdown_widget.dart';

class DropdownMenuLabel<T> extends StatelessWidget {
  const DropdownMenuLabel({
    super.key,
    required this.label,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    required this.value,
    this.errorText,
    this.hint,
  });

  final String label;
  final T? value;
  final List<T> items;
  final String Function(T) itemLabel;
  final ValueChanged<T?> onChanged;
  final String? errorText;
  final String? hint;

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
        AppDropdownWidget<T>(
          items: items,
          itemLabel: itemLabel,
          onChanged: onChanged,
          value: value,
          errorText: errorText,
          hint: hint ?? 'اختار $label',
        ),
      ],
    );
  }
}
