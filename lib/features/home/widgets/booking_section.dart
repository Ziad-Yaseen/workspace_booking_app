import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:workspace_booking/core/constants/constants.dart';
import 'package:workspace_booking/core/cubit/booking/booking_cubit.dart';
import 'package:workspace_booking/core/cubit/booking/booking_states.dart';
import 'package:workspace_booking/features/home/widgets/book_now_button.dart';

const _teal = Color(0xFF4FDBC8);
const _amber = Color(0xFFF5A623);
const _grey = Color(0xFF859490);
const _red = Color(0xFFFF6B6B);

class BookingSection extends StatelessWidget {
  const BookingSection({super.key});

  String _openLabel() {
    final h = FormConfig.openHour;
    final h12 = h % 12 == 0 ? 12 : h % 12;
    return '$h12 ${h >= 12 ? 'مساءً' : 'صباحاً'}';
  }

  String _dayLabel(DateTime d) =>
      '${DateFormat('EEEE', 'ar').format(d)} ${d.day}/${d.month}';

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BookingCubit>();

    return BlocBuilder<BookingCubit, BookingStates>(
      builder: (context, state) {
        final Widget button;
        final Widget status;
        Widget? card;

        switch (state) {
          case BookingLoading():
            button = const BookNowButton(onPressed: null, loading: true);
            status = const _Status(
              color: _teal,
              text: 'بنتأكد من حالة الحجز...',
            );

          case BookNow():
            button = const BookNowButton(onPressed: null, loading: true);
            status = const _Status(color: _teal, text: 'بنبعت الحجز...');

          case NotBookingTime():
            button = const BookNowButton(
              onPressed: null,
              label: 'الحجز لسه مقفول',
              icon: Icons.access_time,
              style: BookButtonStyle.disabled,
            );
            status = _Status(
              color: _amber,
              text: 'الحجز يفتح الساعة ${_openLabel()}',
            );

          case TodayIsHoliday(:final date):
            button = const BookNowButton(
              onPressed: null,
              label: 'مفيش حجز النهارده',
              icon: Icons.nightlight_round,
              style: BookButtonStyle.disabled,
            );
            status = _Status(
              color: _grey,
              text:
                  '${DateFormat('EEEE', 'ar').format(date)} مفيش workspace، فالحجز واقف',
            );
            card = const _InfoCard(
              icon: Icons.coffee_outlined,
              title: 'استمتع بإجازتك',
              subtitle: 'هيفتح باب الحجز تلقائيا لما الإجازة تخلص',
              color: _teal,
            );

          case BookingDone(:final date):
            button = const BookNowButton(
              onPressed: null,
              label: 'تم الحجز',
              icon: Icons.check_circle,
              style: BookButtonStyle.done,
            );
            status = _Status(
              color: _teal,
              text: 'حجزك ليوم ${_dayLabel(date)} اتبعت، مش محتاج تعمل حاجة',
            );
            card = _InfoCard(
              icon: Icons.check_circle_outline,
              title: 'نجح: تم إرسال حجز ${_dayLabel(date)}',
              subtitle: 'تم تحديث المقعد تلقائيا في جدول الحضور',
              color: _teal,
            );

          case BookingError(:final errorMessage):
            button = BookNowButton(onPressed: cubit.retry);
            status = const _Status(color: _teal, text: 'الحجز مفتوح دلوقتي');
            card = _InfoCard(
              icon: Icons.error,
              title: 'فشل: $errorMessage',
              color: _red,
              actionIcon: Icons.refresh,
              onTap: cubit.retry,
            );
        }

        return Column(
          children: [
            button,
            Gap(12.h),
            status,
            if (card != null) ...[Gap(20.h), card],
          ],
        );
      },
    );
  }
}

class _Status extends StatelessWidget {
  const _Status({required this.color, required this.text});
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 8.w,
            height: 8.w,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          Gap(10.w),
          Flexible(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: GoogleFonts.cairo(
                fontWeight: FontWeight.w600,
                fontSize: 13.sp,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.color,
    this.subtitle,
    this.actionIcon,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Color color;
  final IconData? actionIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: color.withValues(alpha: 0.25)),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 22.sp),
              ),
              Gap(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.cairo(
                        color: color,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: GoogleFonts.cairo(
                          color: const Color(0xFFBBCAC6),
                          fontSize: 12.sp,
                        ),
                      ),
                  ],
                ),
              ),
              if (actionIcon != null)
                Icon(actionIcon, color: color, size: 20.sp),
            ],
          ),
        ),
      ),
    );
  }
}
