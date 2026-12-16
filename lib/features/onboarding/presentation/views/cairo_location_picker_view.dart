import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/utils/onboarding_storage.dart';
import '../manager/location_bloc.dart';
import '../widgets/location_bottom_controls.dart';
import '../widgets/location_center_pin.dart';
import '../widgets/location_error_mapper.dart';
import '../widgets/location_search_bar.dart';

/// OpenStreetMap-based location picker centered on Cairo by default.
class CairoLocationPickerView extends StatefulWidget {
  const CairoLocationPickerView({super.key, this.tileProvider});

  final TileProvider? tileProvider;

  @override
  State<CairoLocationPickerView> createState() =>
      _CairoLocationPickerViewState();
}

class _CairoLocationPickerViewState extends State<CairoLocationPickerView> {
  final _mapController = MapController();
  final _searchController = TextEditingController();
  Timer? _reverseDebounce;

  @override
  void dispose() {
    _reverseDebounce?.cancel();
    _searchController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  void _onMapEvent(MapEvent event, String languageCode) {
    if (event is! MapEventMoveEnd) return;
    if (event.source == MapEventSource.mapController) return;
    _reverseDebounce?.cancel();
    _reverseDebounce = Timer(const Duration(milliseconds: 450), () {
      if (!mounted) return;
      final center = event.camera.center;
      context.read<LocationBloc>().add(
        UpdateMapPosition(
          latitude: center.latitude,
          longitude: center.longitude,
          languageCode: languageCode,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final initial = context.read<LocationBloc>().state.location;

    return Scaffold(
      body: BlocConsumer<LocationBloc, LocationState>(
        listener: (context, state) async {
          if (state.status == LocationStatus.ready) {
            _mapController.move(
              LatLng(state.location.latitude, state.location.longitude),
              15,
            );
          } else if (state.status == LocationStatus.saved) {
            await OnboardingStorage.markLocationPermissionSeen();
            if (context.mounted) {
              if (context.canPop()) {
                context.pop(state.location);
              } else {
                context.go(Routes.home);
              }
            }
          } else if (state.status == LocationStatus.permissionDenied ||
              state.status == LocationStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(localizedLocationError(l10n, state.errorCode)),
              ),
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: LatLng(initial.latitude, initial.longitude),
                  initialZoom: 14,
                  onMapEvent: (event) => _onMapEvent(event, l10n.localeName),
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.ordary.app',
                    tileProvider: widget.tileProvider ?? NetworkTileProvider(),
                  ),
                ],
              ),
              const LocationCenterPin(),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppDimensions.mapPaddingHorizontal,
                    AppDimensions.spacingLg,
                    AppDimensions.mapPaddingHorizontal,
                    0,
                  ),
                  child: LocationSearchBar(
                    controller: _searchController,
                    onSubmitted: (query) {
                      context.read<LocationBloc>().add(
                        SearchLocationRequested(
                          query: query,
                          languageCode: l10n.localeName,
                        ),
                      );
                    },
                  ),
                ),
              ),
              LocationBottomControls(
                address: state.location.address,
                isSaving: state.status == LocationStatus.saving,
                onGpsPressed: () {
                  context.read<LocationBloc>().add(
                    RequestCurrentLocation(languageCode: l10n.localeName),
                  );
                },
                onConfirmPressed: () {
                  context.read<LocationBloc>().add(
                    const ConfirmLocationSelection(),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
