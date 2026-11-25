import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/core/components/custom_text_field.dart';

class TextFieldLabel extends StatelessWidget {
  const TextFieldLabel({
    super.key,
    required this.label,
    required this.hint,
    this.keyboardType,
    this.textAlign = TextAlign.start,
    this.suffixIcon,
    this.controller,
    this.errorText,
    this.onChanged,
  });

  final String label;
  final String hint;
  final TextInputType? keyboardType;
  final TextAlign textAlign;
  final IconData? suffixIcon;
  final TextEditingController? controller;
  final String? errorText;
  final ValueChanged<String>? onChanged;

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
        CustomTextField(
          controller: controller,
          textAlign: textAlign,
          keyboard: keyboardType,
          suffixIcon: suffixIcon,
          onChanged: onChanged,
          label: hint,
          errorText: errorText,
        ),
      ],
    );
  }
}
