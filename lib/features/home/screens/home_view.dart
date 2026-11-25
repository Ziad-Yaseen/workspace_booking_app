import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/core/cubit/data/data_cubit.dart';
import 'package:workspace_booking/core/cubit/data/data_state.dart';
import 'package:workspace_booking/features/home/widgets/book_now_button.dart';
import 'package:workspace_booking/features/home/widgets/have_good_day_widget.dart';
import 'package:workspace_booking/features/home/widgets/home_app_bar.dart';
import 'package:workspace_booking/features/home/widgets/home_bg.dart';
import 'package:workspace_booking/features/home/widgets/reservation_details_widget.dart';
import 'package:workspace_booking/features/home/widgets/reservation_status.dart';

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
              Gap(8.h),
              BlocBuilder<DataCubit, DataState>(
                builder: (context, state) {
                  final firstName = state is DataLoaded
                      ? state.data.arabicName.trim().split(' ').first
                      : '';
                  return Text(
                    firstName.isEmpty ? 'أهلا' : 'أهلا $firstName',
                    style: GoogleFonts.cairo(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFBBCAC6),
                    ),
                  );
                },
              ),
              Gap(32.h),
              const ReservationDetailsWidget(),
              Gap(32.h),
              const Spacer(flex: 3),
              BookNow(onPressed: () {}),
              Gap(12.h),
              const ReservationStatus(),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
