import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_booking/core/constants/app_keys.dart';
import 'package:workspace_booking/core/constants/constants.dart';
import 'package:workspace_booking/core/cubit/booking/booking_states.dart';
import 'package:workspace_booking/core/cubit/data/data_state.dart';
import 'package:workspace_booking/core/helpers/shared_prefs_helper.dart';
import 'package:workspace_booking/core/services/booking_service.dart';

// import FormConfig

class BookingCubit extends Cubit<BookingStates> {
  final Future<void> Function(UserData data, DateTime date) submit;

  BookingCubit({required this.submit}) : super(BookingLoading());

  Timer? _timer;
  UserData? _data;
  bool _busy = false;

  DateTime get _target {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day + 1);
  }

  String _key(DateTime d) => '${d.year}-${d.month}-${d.day}';

  void start(UserData data) {
    _data = data;
    _timer?.cancel();
    _check();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => _check());
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  void retry() => _check();

  Future<void> _check() async {
    final data = _data;
    if (data == null || _busy || isClosed) return;

    final now = DateTime.now();
    final target = _target;

    if (SharedPrefsHelper.getString(AppKeys.lastBookedDate) == _key(target)) {
      _emitIfChanged(BookingDone(target));
      return;
    }

    if (target.weekday == FormConfig.blockedWeekday) {
      _emitIfChanged(TodayIsHoliday(target));
      return;
    }

    if (now.hour < FormConfig.openHour) {
      _emitIfChanged(NotBookingTime());
      return;
    }

    await _book(data, target);
  }

  Future<void> _book(UserData data, DateTime target) async {
    _busy = true;
    emit(BookNow(data));
    try {
      await submit(data, target);
      await SharedPrefsHelper.setString(AppKeys.lastBookedDate, _key(target));
      if (!isClosed) emit(BookingDone(target));
    } catch (e) {
      final msg = e is BookingException ? e.message : 'حصلت مشكلة غير متوقعة';
      if (!isClosed) emit(BookingError(msg));
    } finally {
      _busy = false;
    }
  }

  void _emitIfChanged(BookingStates s) {
    if (state.runtimeType != s.runtimeType) emit(s);
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
