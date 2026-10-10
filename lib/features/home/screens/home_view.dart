import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:workspace_booking/features/home/widgets/have_good_day_widget.dart';
import 'package:workspace_booking/features/home/widgets/home_app_bar.dart';
import 'package:workspace_booking/features/home/widgets/home_bg.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF04100F),
      body: HomeBG(
        child: Center(
          child: Column(
            children: [
              const HomeAppBar(),
              Gap(14.h),
              const HaveGoodDayWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
