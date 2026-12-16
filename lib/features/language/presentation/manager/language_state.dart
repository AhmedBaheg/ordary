part of 'language_cubit.dart';

@immutable
sealed class LanguageState {}

final class LanguageInitial extends LanguageState {}

final class LanguageLoading extends LanguageState {}

final class LanguageChanged extends LanguageState {
  LanguageChanged({required this.locale});

  final Locale locale;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LanguageChanged && other.locale == locale;
  }

  @override
  int get hashCode => locale.hashCode;
}

final class LanguageFailure extends LanguageState {
  LanguageFailure({required this.errorMessage});

  final String errorMessage;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LanguageFailure && other.errorMessage == errorMessage;
  }

  @override
  int get hashCode => errorMessage.hashCode;
}
