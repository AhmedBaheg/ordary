import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages the active bottom navigation tab index in the Home shell.
class HomeNavCubit extends Cubit<int> {
  HomeNavCubit() : super(homeIndex);

  static const int homeIndex = 0;
  static const int favoritesIndex = 1;
  static const int cartIndex = 2;
  static const int ordersIndex = 3;
  static const int menuIndex = 4;

  /// Switches the active tab when [index] is within the valid tab range.
  void selectTab(int index) {
    if (index != state && index >= homeIndex && index <= menuIndex) {
      emit(index);
    }
  }
}
