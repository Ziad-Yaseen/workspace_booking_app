import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/constants.dart';
import '../../../data/models/user_profile.dart';
import '../../../data/repositories/booking_repository.dart';
import '../../../data/repositories/profile_repository.dart';

enum Availability { ready, booked, closedTime, blockedDay }

class StatusMessage {
  const StatusMessage(this.ok, this.text);
  final bool ok;
  final String text; 
}

class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._profiles, this._bookings) {
    _init();
  }

  final ProfileRepository _profiles;
  final BookingRepository _bookings;

  static const _weekdays = [
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];

  Timer? _timer;
  bool _disposed = false;
  String? _lastBookedFor;

  UserProfile? profile;
  bool loading = true;
  bool submitting = false;
  StatusMessage? lastResult;

  Future<void> _init() async {
    profile = await _profiles.load();
    _lastBookedFor = await _profiles.lastBookedFor();
    loading = false;
    notifyListeners();
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => notifyListeners(),
    );
  }

  Future<void> reloadProfile() async {
    profile = await _profiles.load();
    notifyListeners();
  }

  DateTime get target {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day + 1);
  }

  String _key(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  String get targetLabel {
    final t = target;
    return '${_weekdays[t.weekday - 1]} ${t.day}/${t.month}';
  }

  String get firstName {
    final name = profile?.nameAr.trim() ?? '';
    return name.isEmpty ? '' : name.split(' ').first;
  }

  Availability get availability {
    final n = DateTime.now();
    if (n.weekday == FormConfig.blockedWeekday) return Availability.blockedDay;
    if (_lastBookedFor == _key(target)) return Availability.booked;
    if (n.hour < FormConfig.openHour) return Availability.closedTime;
    return Availability.ready;
  }

  String get buttonLabel => switch (availability) {
    Availability.ready => 'احجز دلوقتي',
    Availability.booked => 'تم الحجز',
    Availability.closedTime => 'الحجز لسه مقفول',
    Availability.blockedDay => 'مفيش حجز النهارده',
  };

  String get reason => switch (availability) {
    Availability.ready => 'الحجز مفتوح دلوقتي',
    Availability.booked => 'حجزك ليوم $targetLabel اتبعت، مش محتاج تعمل حاجة',
    Availability.closedTime =>
      'الحجز بيفتح الساعة ${FormConfig.openHour - 12} مساءً',
    Availability.blockedDay => 'الجمعة مفيش workspace، فالحجز واقف',
  };

  Future<void> book() async {
    final p = profile;
    if (p == null || submitting || availability != Availability.ready) return;

    submitting = true;
    lastResult = null;
    notifyListeners();

    final day = target;
    final result = await _bookings.book(p, day);

    if (result.ok) {
      _lastBookedFor = _key(day);
      await _profiles.setLastBookedFor(_lastBookedFor!);
      lastResult = StatusMessage(true, 'نجح: تم إرسال حجز $targetLabel');
      HapticFeedback.mediumImpact();
    } else {
      lastResult = StatusMessage(false, 'فشل: ${result.reason}');
      HapticFeedback.heavyImpact();
    }

    submitting = false;
    notifyListeners();
  }

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}
