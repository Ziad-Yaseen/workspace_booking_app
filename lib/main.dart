import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workspace_booking/app.dart';
import 'package:workspace_booking/core/cubit/data/data_cubit.dart';
import 'package:workspace_booking/core/cubit/form_selection/form_selection_cubit.dart';
import 'package:workspace_booking/core/helpers/shared_prefs_helper.dart';
import 'package:workspace_booking/core/services/secure_storage_service.dart';

import 'core/cubit/booking/profile_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final profiles = ProfileRepository();
  final hasProfile = await profiles.load() != null;
  await SharedPrefsHelper.init();
  await initializeDateFormatting('ar');

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => DataCubit(SecureStorageService())..loadData(),
        ),
        BlocProvider(create: (_) => FormSelectionCubit()),
      ],
      child: WorkspaceBooking(hasProfile: hasProfile),
    ),
  );
}
