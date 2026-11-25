import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:workspace_booking/core/routes/app_router.dart';
import 'package:workspace_booking/core/theme/app_theme.dart';


class WorkspaceBooking extends StatelessWidget {
  const WorkspaceBooking({super.key, required this.hasProfile});
  final bool hasProfile;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 920),
      minTextAdapt: true,
      splitScreenMode: false,
      builder: (context, child) => MaterialApp.router(
        title: 'Workspace Booking',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: AppRouter.router,
        builder: (context, child) =>
            Directionality(textDirection: TextDirection.rtl, child: child!),
      ),
    );
  }
}
