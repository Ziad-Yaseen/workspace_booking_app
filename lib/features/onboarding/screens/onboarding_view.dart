import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:workspace_booking/core/cubit/data/data_cubit.dart';
import 'package:workspace_booking/core/cubit/data/data_state.dart';
import 'package:workspace_booking/core/cubit/form_selection/form_selection_cubit.dart';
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
  final _arName = TextEditingController();
  final _enName = TextEditingController();
  final _phone = TextEditingController();
  final _id = TextEditingController();
  final _email = TextEditingController();

  @override
  void initState() {
    super.initState();
    final s = context.read<DataCubit>().state;
    if (s is DataLoaded) _fill(s.data);
  }

  Future<void> _save() async {
    final sel = context.read<FormSelectionCubit>().state;
    final ok = await context.read<DataCubit>().saveData(
      arabicName: _arName.text,
      englishName: _enName.text,
      phoneNumber: _phone.text,
      idNumber: _id.text,
      emailAddress: _email.text,
      age: sel.age,
      gender: sel.gender,
      academicDegree: sel.degree,
      college: sel.college,
      governorate: sel.governorate,
    );

    if (ok && mounted) context.goNamed(RouteNames.home);
  }

  @override
  void dispose() {
    _arName.dispose();
    _enName.dispose();
    _phone.dispose();
    _id.dispose();
    _email.dispose();
    super.dispose();
  }

  void _fill(UserData d) {
    _arName.text = d.arabicName;
    _enName.text = d.englishName;
    _phone.text = d.phoneNumber;
    _id.text = d.idNumber;
    _email.text = d.emailAddress;
    context.read<FormSelectionCubit>().fillFrom(d);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DataCubit, DataState>(
      listenWhen: (prev, curr) => curr is! DataLoaded && curr is DataLoaded,
      listener: (context, state) => _fill((state as DataLoaded).data),

      child: OnboardingBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!widget.isEdit) const OnboardingHeader(),
                Gap(24.h),
                PersonalDataWidget(
                  arName: _arName,
                  enName: _enName,
                  phone: _phone,
                  id: _id,
                  email: _email,
                ),
                Gap(16.h),
                const StudyData(),
                Gap(28.h),
                const TextIconRow(),
                Gap(28.h),
                SaveAndStartButton(isEdit: widget.isEdit, onPressed: _save),
                Gap(28.h),
                if (widget.isEdit)
                  DeleteMyData(
                    onPressed: () {
                      context.read<DataCubit>().clearData();
                      _arName.clear();
                      _enName.clear();
                      _phone.clear();
                      _id.clear();
                      _email.clear();
                      context.read<FormSelectionCubit>().fillFrom(
                        const UserData(
                          arabicName: '',
                          englishName: '',
                          phoneNumber: '',
                          idNumber: '',
                          emailAddress: '',
                          age: Age.none,
                          gender: Gender.none,
                          academicDegree: AcademicDegree.none,
                          college: College.none,
                          governorate: Governorate.none,
                        ),
                      );
                    },
                  ),
                Gap(24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
