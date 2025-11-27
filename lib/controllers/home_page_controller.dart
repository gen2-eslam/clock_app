import 'dart:async';

import 'package:intl/intl.dart';
import 'package:riverpod/legacy.dart';

class HomePageNotifier extends StateNotifier {
  HomePageNotifier() : super(null);

  String formattedTime = DateFormat.jm().format(DateTime.now());
  String formattedDate = DateFormat("EEE, d MMM").format(DateTime.now());
  String timeZoneString = DateTime.now().timeZoneOffset
      .toString()
      .split('.')
      .first;
  String offsetSign = '';
  int currentIndex = 0;

  // @override
  // void onInit() {
  //   updateTime();
  //   changeOffsetSign();
  //   super.onInit();
  // }

  void changeOffsetSign() {
    if (!timeZoneString.startsWith("-")) {
      offsetSign = "+";
    }
  }

  void updateTime() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      formattedTime = DateFormat.jm().format(DateTime.now()).toString();
    });
  }

  void updateIndex(int index) {
    currentIndex = index;
  }
}
