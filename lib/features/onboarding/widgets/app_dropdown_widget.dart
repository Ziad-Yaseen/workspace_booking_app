import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppDropdownWidget extends StatelessWidget {
  const AppDropdownWidget({
    super.key,
    required this.items,
    required this.label,
    required this.onChanged,
    required this.value,
    this.validator,
  });
  final String? value;
  final List<String> items;
  final String label;
  final ValueChanged<String> onChanged;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      key: ValueKey(value),
      initialValue: value,
      isExpanded: true,
      icon: const Icon(
        Icons.keyboard_arrow_down_rounded,
        color: Color(0xFF859490),
      ),
      dropdownColor: const Color(0xFF1F2C2B),
      borderRadius: BorderRadius.circular(16.r),
      decoration: InputDecoration(
        // labelText: label,
        // border: const OutlineInputBorder(),
      ),
      selectedItemBuilder: (BuildContext context) {
        return items.map<Widget>((String item) {
          return Text(
            item,
            style: GoogleFonts.cairo(
              color: const Color(0xFFD7E6E3),
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
            overflow: TextOverflow.ellipsis,
          );
        }).toList();
      },
      items: items.map((i) {
        final isSelected = value == i;

        return DropdownMenuItem<String>(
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
                    i,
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
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
      validator: validator,
    );
  }
}
