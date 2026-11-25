import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.initial,
    required this.onChanged,
    required this.validator,
    this.keyboard,
    this.ltr = false,
    this.label,
    this.textAlign = TextAlign.start,
    this.suffixIcon,
  });
  final String initial;
  final ValueChanged<String> onChanged;
  final TextInputType? keyboard;
  final bool ltr;
  final String? Function(String?)? validator;
  final String? label;
  final TextAlign textAlign;
  final IconData? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textAlign: textAlign,
      autofocus: false,
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },  
      initialValue: initial,
      onChanged: onChanged,
      validator: validator,
      keyboardType: keyboard,
      textDirection: ltr ? TextDirection.ltr : null,
      decoration: InputDecoration(
        // contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: const Color(0xFF859490))
            : null,
        // labelText: label,
        // border: const OutlineInputBorder(),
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
