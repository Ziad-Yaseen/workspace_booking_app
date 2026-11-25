import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppDropdownWidget<T> extends StatelessWidget {
  const AppDropdownWidget({
    super.key,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    required this.value,
    this.errorText,
    this.hint,
  });

  final T? value;
  final List<T> items;
  final String Function(T) itemLabel;
  final ValueChanged<T?> onChanged;
  final String? errorText;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      key: ValueKey(value),
      initialValue: value,
      isExpanded: true,
      icon: const Icon(
        Icons.keyboard_arrow_down_rounded,
        color: Color(0xFF859490),
      ),
      dropdownColor: const Color(0xFF1F2C2B),
      borderRadius: BorderRadius.circular(16.r),
      hint: hint == null
          ? null
          : Text(
              hint!,
              style: GoogleFonts.cairo(
                color: const Color(0xFF859490),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
              overflow: TextOverflow.ellipsis,
            ),
      decoration: InputDecoration(
        errorText: errorText,
        errorStyle: GoogleFonts.cairo(fontSize: 12.sp),
      ),
      selectedItemBuilder: (context) => items
          .map<Widget>(
            (item) => Text(
              itemLabel(item),
              style: GoogleFonts.cairo(
                color: const Color(0xFFD7E6E3),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          )
          .toList(),
      items: items.map((i) {
        final isSelected = value == i;

        return DropdownMenuItem<T>(
          value: i,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Color(0xFF2A3937), width: 1),
              ),
            ),
            child: Row(
              children: [
                if (isSelected) ...[
                  const Icon(
                    Icons.check_circle,
                    color: Color(0xFF4DB6AC),
                    size: 20,
                  ),
                  SizedBox(width: 8.w),
                ],
                Expanded(
                  child: Text(
                    itemLabel(i),
                    style: GoogleFonts.cairo(
                      color: isSelected
                          ? const Color(0xFF4DB6AC)
                          : const Color(0xFFC7D4D0),
                      fontSize: 14.sp,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
