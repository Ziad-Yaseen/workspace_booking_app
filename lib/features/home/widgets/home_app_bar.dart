import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/core/routes/route_names.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
      decoration: BoxDecoration(
        color: const Color(0xFF04100F).withValues(alpha: 0.6),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Text(
              'حجز الـ Workspace',
              style: GoogleFonts.cairo(
                color: const Color(0xFFF4FBFA),
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
            const Spacer(),
            ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                child: IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.07),
                  ),
                  icon: const Icon(
                    Icons.manage_accounts_outlined,
                    color: Color(0xFFA3B8B5),
                  ),
                  onPressed: () {
                    context.pushNamed(RouteNames.onboarding, extra: true);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
