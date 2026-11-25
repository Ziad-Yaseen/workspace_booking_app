import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:workspace_booking/app.dart';

import 'data/repositories/booking_repository.dart';
import 'data/repositories/profile_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final profiles = ProfileRepository();
  final hasProfile = await profiles.load() != null;

  runApp(
    MultiProvider(
      providers: [
        Provider<ProfileRepository>.value(value: profiles),
        Provider<BookingRepository>(create: (_) => BookingRepository()),
      ],
      child: WorkspaceBooking(hasProfile: hasProfile),
    ),
  );
}
