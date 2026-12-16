import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/use_cases/change_language_use_case.dart';
import '../../domain/use_cases/get_language_use_case.dart';

part 'language_state.dart';

/// Manages the selected application locale via language domain use cases.
class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit({
    required this._changeLanguageUseCase,
    required this._getLanguageUseCase,
  }) : super(LanguageInitial());

  static const String defaultCode = 'ar';
  static const String englishCode = 'en';
  static const String arabicCode = 'ar';

  final ChangeLanguageUseCase _changeLanguageUseCase;
  final GetLanguageUseCase _getLanguageUseCase;

  String _currentLanguageCode = defaultCode;

  String get currentLanguageCode => _currentLanguageCode;

  bool get hasCompletedLanguageSelection =>
      _getLanguageUseCase.hasSelectedLanguage();

  void previewLanguage(String lang) {
    if (_currentLanguageCode == lang && state is LanguageChanged) return;
    _currentLanguageCode = lang;
    emit(LanguageChanged(locale: Locale(lang)));
  }

  Future<void> changeLanguage(String lang) async {
    emit(LanguageLoading());

    final result = await _changeLanguageUseCase.call(lang);

    if (result is Success<void>) {
      _currentLanguageCode = lang;
      emit(LanguageChanged(locale: Locale(lang)));
    } else if (result is Failure<void>) {
      emit(LanguageFailure(errorMessage: result.errorMessage));
    }
  }

  Future<void> getLanguage() async {
    emit(LanguageLoading());

    final result = await _getLanguageUseCase.call();

    if (result is Success<String>) {
      _currentLanguageCode = result.data;
      emit(LanguageChanged(locale: Locale(result.data)));
    } else if (result is Failure<String>) {
      emit(LanguageFailure(errorMessage: result.errorMessage));
    }
  }
}
