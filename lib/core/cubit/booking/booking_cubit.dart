import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_booking/core/cubit/booking/booking_states.dart';

class BookingCubit extends Cubit<BookingStates> {
  BookingCubit() : super(BookingLoading());

  
}
