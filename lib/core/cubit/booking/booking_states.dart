import 'package:workspace_booking/core/cubit/data/data_state.dart';

class BookingStates {}

class BookingLoading extends BookingStates {}

class BookNow extends BookingStates {
  final UserData data;
  BookNow(this.data);
}

class NotBookingTime extends BookingStates {}

class TodayIsHoliday extends BookingStates {}

class BookingDone extends BookingStates {}

class BookingError extends BookingStates {
  final String errorMessage;

  BookingError(this.errorMessage);
}
