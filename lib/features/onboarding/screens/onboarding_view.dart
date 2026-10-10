import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:workspace_booking/core/routes/route_names.dart';
import 'package:workspace_booking/features/onboarding/widgets/onboarding_background.dart';
import 'package:workspace_booking/features/onboarding/widgets/onboarding_header.dart';
import 'package:workspace_booking/features/onboarding/widgets/personal_data.dart';
import 'package:workspace_booking/features/onboarding/widgets/save_ans_start_button.dart';
import 'package:workspace_booking/features/onboarding/widgets/study_data.dart';
import 'package:workspace_booking/features/onboarding/widgets/text_icon_row.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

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
              OnboardingHeader(),
              Gap(24.h),
              PersonalDataWidget(),
              Gap(16.h),
              StudyData(),
              Gap(28.h),
              TextIconRow(),
              Gap(28.h),
              SaveAndStartButton(
                onPressed: () {
                  context.pushNamed(RouteNames.home);
                },
              ),
              Gap(24.h),
            ],
          ),
        ),
      ),
    );
  }
}
