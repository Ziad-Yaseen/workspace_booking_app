import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:workspace_booking/features/onboarding/widgets/onboarding_background.dart';

import '../../../data/repositories/booking_repository.dart';
import '../../../core/cubit/booking/profile_repository.dart';
import '../../../core/cubit/booking/home_view_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (c) => HomeViewModel(
        c.read<ProfileRepository>(),
        c.read<BookingRepository>(),
      ),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  Future<void> _editProfile(BuildContext context) async {
    final vm = context.read<HomeViewModel>();
    final nav = Navigator.of(context);
    await nav.push(MaterialPageRoute(
      builder: (_) => OnboardingBackground(child: SizedBox()),
    ));
    vm.reloadProfile();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
    final theme = Theme.of(context);
    final ready = vm.availability == Availability.ready && !vm.submitting;

    return Scaffold(
      appBar: AppBar(
        title: const Text('حجز الـ Workspace'),
        actions: [
          IconButton(
            tooltip: 'بياناتي',
            icon: const Icon(Icons.manage_accounts_outlined),
            onPressed: () => _editProfile(context),
          ),
        ],
      ),
      body: vm.loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    vm.firstName.isEmpty ? 'أهلاً' : 'أهلاً ${vm.firstName}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'حجز يوم ${vm.targetLabel}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 28),
                  FilledButton.icon(
                    onPressed: ready ? () => vm.book() : null,
                    icon: vm.submitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : Icon(vm.availability == Availability.booked
                            ? Icons.check_circle_outline
                            : Icons.event_available),
                    label: Text(vm.buttonLabel),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(68),
                      textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    vm.reason,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 24),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    child: vm.lastResult == null
                        ? const SizedBox(width: double.infinity)
                        : _ResultBanner(message: vm.lastResult!),
                  ),
                ],
              ),
            ),
    );
  }
}

class _ResultBanner extends StatelessWidget {
  const _ResultBanner({required this.message});
  final StatusMessage message;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bg = message.ok ? const Color(0xFFDDF3E4) : cs.errorContainer;
    final fg = message.ok ? const Color(0xFF14532D) : cs.onErrorContainer;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(message.ok ? Icons.check_circle : Icons.error, color: fg),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message.text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: fg, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
