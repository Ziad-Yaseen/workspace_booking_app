import 'package:workspace_booking/core/cubit/data/data_state.dart';

sealed class BookingStates {}

class BookingLoading extends BookingStates {}

class BookNow extends BookingStates {
  final UserData data;
  BookNow(this.data, {Null onPressed});
}

class NotBookingTime extends BookingStates {}

class TodayIsHoliday extends BookingStates {
  final DateTime date;
  TodayIsHoliday(this.date);
}

class BookingDone extends BookingStates {
  final DateTime date;
  BookingDone(this.date);
}

class BookingError extends BookingStates {
  final String errorMessage;

  BookingError(this.errorMessage);
}
