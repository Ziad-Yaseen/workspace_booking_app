import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/core/cubit/data/data_cubit.dart';
import 'package:workspace_booking/core/cubit/data/data_state.dart';
import 'package:workspace_booking/features/onboarding/widgets/card_widget.dart';
import 'package:workspace_booking/features/onboarding/widgets/circle_icon_container.dart';
import 'package:workspace_booking/features/onboarding/widgets/text_field_label.dart';

class PersonalDataWidget extends StatelessWidget {
  const PersonalDataWidget({
    super.key,
    required this.arName,
    required this.enName,
    required this.phone,
    required this.id,
    required this.email,
  });

  final TextEditingController arName;
  final TextEditingController enName;
  final TextEditingController phone;
  final TextEditingController id;
  final TextEditingController email;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DataCubit>().state;
    final cubit = context.read<DataCubit>();
    String? err(DataField f) => state is DataInvalid ? state.errorOf(f) : null;

    return CardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleIconContainer(
                color: Color(0xFF4FDBC8),
                icon: Icons.person_outlined,
              ),
              Gap(8.w),
              Text(
                'بياناتك الشخصية',
                style: GoogleFonts.cairo(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Gap(16.h),
          TextFieldLabel(
            label: 'الاسم بالعربي',
            hint: 'اسمك بالكامل بالعربي',
            keyboardType: TextInputType.name,
            controller: arName,
            errorText: err(DataField.arabicName),
            onChanged: (_) => cubit.clearError(DataField.arabicName),
          ),
          Gap(16.h),
          TextFieldLabel(
            label: 'Name in English',
            hint: 'Your full name',
            textAlign: TextAlign.end,
            keyboardType: TextInputType.name,
            controller: enName,
            errorText: err(DataField.englishName),
            onChanged: (_) => cubit.clearError(DataField.englishName),
          ),
          Gap(16.h),
          TextFieldLabel(
            label: 'رقم الموبايل (واتساب)',
            hint: '01012345678',
            keyboardType: TextInputType.phone,
            textAlign: TextAlign.end,
            suffixIcon: Icons.phone_android,
            controller: phone,
            errorText: err(DataField.phoneNumber),
            onChanged: (_) => cubit.clearError(DataField.phoneNumber),
          ),
          Gap(16.h),
          TextFieldLabel(
            label: 'رقم الـ ID',
            hint: 'الرقم القومي (14 رقم)',
            keyboardType: TextInputType.number,
            textAlign: TextAlign.end,
            suffixIcon: Icons.badge_outlined,
            controller: id,
            errorText: err(DataField.idNumber),
            onChanged: (_) => cubit.clearError(DataField.idNumber),
          ),
          Gap(16.h),
          TextFieldLabel(
            label: 'الإيميل',
            hint: 'name@example.com',
            keyboardType: TextInputType.emailAddress,
            textAlign: TextAlign.end,
            suffixIcon: Icons.email_outlined,
            controller: email,
            errorText: err(DataField.emailAddress),
            onChanged: (_) => cubit.clearError(DataField.emailAddress),
          ),
        ],
      ),
    );
  }
}
