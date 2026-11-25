import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:workspace_booking/core/routes/route_names.dart';
import 'package:workspace_booking/features/onboarding/widgets/delete_my_data.dart';
import 'package:workspace_booking/features/onboarding/widgets/onboarding_background.dart';
import 'package:workspace_booking/features/onboarding/widgets/onboarding_header.dart';
import 'package:workspace_booking/features/onboarding/widgets/personal_data.dart';
import 'package:workspace_booking/features/onboarding/widgets/save_ans_start_button.dart';
import 'package:workspace_booking/features/onboarding/widgets/study_data.dart';
import 'package:workspace_booking/features/onboarding/widgets/text_icon_row.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key, this.isEdit = false});
  final bool isEdit;

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return OnboardingBackground(
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              if (!widget.isEdit) const OnboardingHeader(),
              Gap(24.h),
              const PersonalDataWidget(),
              Gap(16.h),
              const StudyData(),
              Gap(28.h),
              const TextIconRow(),
              Gap(28.h),
              SaveAndStartButton(
                isEdit: widget.isEdit,
                onPressed: () {
                  widget.isEdit ? null : context.pushNamed(RouteNames.home);
                },
              ),
              Gap(8.h),
              if (widget.isEdit) DeleteMyData(onPressed: () {}),
              Gap(24.h),
            ],
          ),
        ),
      ),
    );
  }
}
