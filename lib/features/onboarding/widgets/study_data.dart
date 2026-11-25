import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:workspace_booking/core/cubit/data/data_cubit.dart';
import 'package:workspace_booking/core/cubit/data/data_state.dart';
import 'package:workspace_booking/core/cubit/form_selection/form_selection_cubit.dart';
import 'package:workspace_booking/features/onboarding/widgets/card_widget.dart';
import 'package:workspace_booking/features/onboarding/widgets/circle_icon_container.dart';
import 'package:workspace_booking/features/onboarding/widgets/dropdown_menu_label.dart';

class StudyData extends StatelessWidget {
  const StudyData({super.key});

  @override
  Widget build(BuildContext context) {
    final dataState = context.watch<DataCubit>().state;
    final dataCubit = context.read<DataCubit>();
    final sel = context.watch<FormSelectionCubit>().state;
    final form = context.read<FormSelectionCubit>();
    String? err(DataField f) =>
        dataState is DataInvalid ? dataState.errorOf(f) : null;
    return CardWidget(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            children: [
              const CircleIconContainer(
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
                child: DropdownMenuLabel<Age>(
                  label: 'السن',
                  items: Age.values.where((e) => e != Age.none).toList(),
                  itemLabel: (e) => e.label,
                  value: sel.age == Age.none ? null : sel.age,
                  onChanged: (v) {
                    form.setAge(v);
                    dataCubit.clearError(DataField.age);
                  },
                  errorText: err(DataField.age),
                ),
              ),
              Gap(12.w),
              Expanded(
                child: DropdownMenuLabel<Gender>(
                  label: 'النوع',
                  items: Gender.values.where((e) => e != Gender.none).toList(),
                  itemLabel: (e) => e.label,
                  value: sel.gender == Gender.none ? null : sel.gender,
                  onChanged: (v) {
                    form.setGender(v);
                    dataCubit.clearError(DataField.gender);
                  },
                  errorText: err(DataField.gender),
                ),
              ),
            ],
          ),
          Gap(14.h),
          DropdownMenuLabel<AcademicDegree>(
            label: 'الدرجة العلمية',
            items: AcademicDegree.values
                .where((e) => e != AcademicDegree.none)
                .toList(),
            itemLabel: (e) => e.label,
            value: sel.degree == AcademicDegree.none ? null : sel.degree,
            onChanged: (v) {
              form.setDegree(v);
              dataCubit.clearError(DataField.academicDegree);
            },
            errorText: err(DataField.academicDegree),
          ),
          Gap(14.h),
          DropdownMenuLabel<College>(
            label: 'الكلية',
            items: College.values.where((e) => e != College.none).toList(),
            itemLabel: (e) => e.label,
            value: sel.college == College.none ? null : sel.college,
            onChanged: (v) {
              form.setCollege(v);
              dataCubit.clearError(DataField.college);
            },
            errorText: err(DataField.college),
          ),
          Gap(14.h),
          DropdownMenuLabel<Governorate>(
            label: 'المحافظة',
            items: Governorate.values
                .where((e) => e != Governorate.none)
                .toList(),
            itemLabel: (e) => e.label,
            value: sel.governorate == Governorate.none ? null : sel.governorate,
            onChanged: (v) {
              form.setGovernorate(v);
              dataCubit.clearError(DataField.governorate);
            },
            errorText: err(DataField.governorate),
          ),
        ],
      ),
    );
  }
}
