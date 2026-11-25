import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workspace_booking/core/cubit/booking/booking_cubit.dart';
import 'package:workspace_booking/core/cubit/data/data_cubit.dart';
import 'package:workspace_booking/core/cubit/data/data_state.dart';
import 'package:workspace_booking/core/services/booking_service.dart';
import 'package:workspace_booking/features/home/widgets/booking_section.dart';
import 'package:workspace_booking/features/home/widgets/have_good_day_widget.dart';
import 'package:workspace_booking/features/home/widgets/home_app_bar.dart';
import 'package:workspace_booking/features/home/widgets/home_bg.dart';
import 'package:workspace_booking/features/home/widgets/reservation_details_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = BookingCubit(submit: BookingService.submit);
        final s = context.read<DataCubit>().state;
        if (s is DataLoaded) cubit.start(s.data);
        return cubit;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF04100F),
        body: HomeBG(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.sizeOf(context).height,
              ),
              child: Column(
                children: [
                  const HomeAppBar(),
                  Gap(14.h),
                  const HaveGoodDayWidget(),
                  Gap(8.h),
                  Gap(32.h),
                  const ReservationDetailsWidget(),
                  Gap(48.h),
                  const BookingSection(),
                  Gap(32.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
