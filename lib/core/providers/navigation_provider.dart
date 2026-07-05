import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/app_constants.dart';

class NavigationNotifier extends StateNotifier<int> {
  NavigationNotifier() : super(0);

  void setIndex(int index) {
    state = index;
  }

  void goToRoute(String route) {
    switch (route) {
      case AppConstants.todayRoute:
        state = 0;
        break;
      case AppConstants.plannerRoute:
        state = 1;
        break;
      case AppConstants.medicationRoute:
        state = 2;
        break;
      case AppConstants.settingsRoute:
        state = 3;
        break;
    }
  }
}

final navigationProvider = StateNotifierProvider<NavigationNotifier, int>((ref) {
  return NavigationNotifier();
});
