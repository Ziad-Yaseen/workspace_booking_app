import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.initial,
    this.onChanged,
    this.validator,
    this.keyboard,
    this.ltr = false,
    this.label,
    this.textAlign = TextAlign.start,
    this.suffixIcon,
    this.controller,
    this.errorText,
  });

  final String? initial; // بيشتغل بس لو مفيش controller
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboard;
  final bool ltr;
  final String? Function(String?)? validator;
  final String? label;
  final TextAlign textAlign;
  final IconData? suffixIcon;
  final TextEditingController? controller;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textAlign: textAlign,
      autofocus: false,
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      initialValue: controller == null ? initial : null,
      controller: controller,
      onChanged: onChanged,
      validator: validator,
      keyboardType: keyboard,
      textDirection: ltr ? TextDirection.ltr : null,
      decoration: InputDecoration(
        errorText: errorText,
        errorStyle: GoogleFonts.cairo(fontSize: 12.sp),
        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: const Color(0xFF859490))
            : null,
        hintText: label,
        hintStyle: GoogleFonts.cairo(
          fontWeight: FontWeight.w400,
          fontSize: 14.sp,
          color: const Color(0xFF859490),
        ),
      ),
    );
  }
}
