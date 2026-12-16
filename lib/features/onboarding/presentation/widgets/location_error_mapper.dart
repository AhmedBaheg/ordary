import '../../../../core/localization/generated/app_localizations.dart';
import '../../domain/repositories/location_repository.dart';

/// Maps domain location error codes to localized user-facing messages.
String localizedLocationError(AppLocalizations l10n, String? code) {
  return switch (code) {
    LocationErrorCodes.serviceDisabled => l10n.locationServiceDisabled,
    LocationErrorCodes.permissionDenied => l10n.locationPermissionDenied,
    _ => l10n.locationLookupFailed,
  };
}
