import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/constants.dart';
import '../../../data/models/user_profile.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../viewmodels/onboarding_view_model.dart';
import '../../home/screens/home_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, this.existing});

  final UserProfile? existing;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (c) =>
          OnboardingViewModel(c.read<ProfileRepository>(), existing: existing),
      child: _OnboardingForm(isEdit: existing != null),
    );
  }
}

class _OnboardingForm extends StatefulWidget {
  const _OnboardingForm({required this.isEdit});
  final bool isEdit;

  @override
  State<_OnboardingForm> createState() => _OnboardingFormState();
}

class _OnboardingFormState extends State<_OnboardingForm> {
  final _formKey = GlobalKey<FormState>();
  static const _gap = SizedBox(height: 14);

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final vm = context.read<OnboardingViewModel>();
    final nav = Navigator.of(context);
    await vm.save();
    if (widget.isEdit) {
      nav.pop();
    } else {
      nav.pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
    }
  }

  Future<void> _confirmClear() async {
    final vm = context.read<OnboardingViewModel>();
    final nav = Navigator.of(context);
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('مسح كل بياناتي؟'),
        content: const Text('هيتمسح كل اللي متخزن على الموبايل، وهتدخل بياناتك من الأول.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('امسح')),
        ],
      ),
    );
    if (yes != true) return;
    await vm.clearAll();
    nav.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const OnboardingPage()),
      (_) => false,
    );
  }

  Widget _text({
    required String label,
    required String initial,
    required ValueChanged<String> onChanged,
    required String? Function(String?) validator,
    TextInputType? keyboard,
    bool ltr = false,
  }) {
    return TextFormField(
      initialValue: initial,
      onChanged: onChanged,
      validator: validator,
      keyboardType: keyboard,
      textDirection: ltr ? TextDirection.ltr : null,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
    );
  }

  Widget _dropdown({
    required String label,
    required List<String> items,
    required String? value,
    required ValueChanged<String> onChanged,
    String? Function(String?)? validator,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      items: [
        for (final i in items)
          DropdownMenuItem(value: i, child: Text(i, overflow: TextOverflow.ellipsis)),
      ],
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OnboardingViewModel>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(widget.isEdit ? 'بياناتي' : 'أهلاً بيك')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              if (!widget.isEdit) ...[
                Text('ادخل بياناتك مرة واحدة بس', style: theme.textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(
                  'هتتخزن مشفرة على موبايلك ومش بتتبعت لأي حد غير فورم الحجز نفسه لما تدوس احجز.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
              ],
              _text(
                label: 'الاسم بالعربي',
                initial: vm.nameAr,
                onChanged: (v) => vm.nameAr = v,
                validator: OnboardingViewModel.required,
              ),
              _gap,
              _text(
                label: 'Name in English',
                initial: vm.nameEn,
                onChanged: (v) => vm.nameEn = v,
                validator: OnboardingViewModel.required,
                ltr: true,
              ),
              _gap,
              _text(
                label: 'رقم الموبايل (واتساب)',
                initial: vm.phone,
                onChanged: (v) => vm.phone = v,
                validator: OnboardingViewModel.phoneValidator,
                keyboard: TextInputType.phone,
                ltr: true,
              ),
              _gap,
              _text(
                label: 'رقم الـ ID',
                initial: vm.studentId,
                onChanged: (v) => vm.studentId = v,
                validator: OnboardingViewModel.required,
                keyboard: TextInputType.number,
                ltr: true,
              ),
              _gap,
              _text(
                label: 'الإيميل',
                initial: vm.email,
                onChanged: (v) => vm.email = v,
                validator: OnboardingViewModel.emailValidator,
                keyboard: TextInputType.emailAddress,
                ltr: true,
              ),
              _gap,
              _dropdown(label: 'السن', items: Options.ages, value: vm.age, onChanged: vm.setAge),
              _gap,
              _dropdown(label: 'النوع', items: Options.genders, value: vm.gender, onChanged: vm.setGender),
              _gap,
              _dropdown(label: 'الدرجة العلمية', items: Options.degrees, value: vm.degree, onChanged: vm.setDegree),
              _gap,
              _dropdown(
                label: 'الكلية',
                items: Options.colleges,
                value: vm.college,
                onChanged: vm.setCollege,
                validator: OnboardingViewModel.pick,
              ),
              _gap,
              _dropdown(
                label: 'المحافظة',
                items: Options.governorates,
                value: vm.governorate,
                onChanged: vm.setGovernorate,
                validator: OnboardingViewModel.pick,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: vm.saving ? null : _submit,
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                child: Text(widget.isEdit ? 'حفظ التعديلات' : 'حفظ وابدأ'),
              ),
              if (widget.isEdit) ...[
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _confirmClear,
                  style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
                  child: const Text('مسح كل بياناتي'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
