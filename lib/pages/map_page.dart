import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:permission_handler/permission_handler.dart';
import '../generated/l10n.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_spacing.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _controller;
  LatLng _selectedLocation = const LatLng(37.5665, 126.9780); // Seoul default
  String _selectedAddress = '';
  Set<Marker> _markers = {};
  String? _mapStyle;
  Timer? _debounceTimer;
  
  // Static cache for map styles
  static String? _cachedDarkStyle;

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(37.5665, 126.9780), // Seoul
    zoom: 14.0,
  );

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadMapStyle();
  }

  Future<void> _loadMapStyle() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isDark) {
      // Cache dark style if not already cached
      _cachedDarkStyle ??= await rootBundle.loadString(
        'assets/map_styles/dark_map_style.json',
      );
      if (_mapStyle != _cachedDarkStyle) {
        setState(() {
          _mapStyle = _cachedDarkStyle;
        });
      }
    } else {
      if (_mapStyle != null) {
        setState(() {
          _mapStyle = null; // 라이트 모드는 기본 스타일 사용
        });
      }
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      final permission = await _checkLocationPermission();
      if (!permission) {
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final newLocation = LatLng(position.latitude, position.longitude);
      await _updateSelectedLocation(newLocation);

      _controller?.animateCamera(CameraUpdate.newLatLng(newLocation));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error getting location: $e')));
      }
    }
  }

  Future<bool> _checkLocationPermission() async {
    debugPrint('Checking location permission...');

    // 위치 서비스가 활성화되어 있는지 먼저 확인
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    debugPrint('Location service enabled: $serviceEnabled');

    if (!serviceEnabled) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enable location services')),
        );
      }
      return false;
    }

    // Geolocator의 권한 확인 사용
    LocationPermission permission = await Geolocator.checkPermission();
    debugPrint('Current permission: $permission');

    if (permission == LocationPermission.denied) {
      debugPrint('Requesting location permission...');
      permission = await Geolocator.requestPermission();
      debugPrint('Permission after request: $permission');
    }

    if (permission == LocationPermission.deniedForever) {
      debugPrint('Permission denied forever');
      if (mounted) {
        _showPermissionDialog();
      }
      return false;
    }

    if (permission == LocationPermission.denied) {
      debugPrint('Permission denied');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).locationPermissionDenied)),
        );
      }
      return false;
    }

    debugPrint(
      'Permission granted: ${permission == LocationPermission.whileInUse || permission == LocationPermission.always}',
    );
    return permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(S.of(context).locationPermissionDenied),
        content: Text(S.of(context).locationPermissionRequired),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(S.of(context).cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              openAppSettings();
            },
            child: Text(S.of(context).openSettings),
          ),
        ],
      ),
    );
  }

  Future<void> _updateSelectedLocation(LatLng location) async {
    // Cancel previous debounce timer
    _debounceTimer?.cancel();
    
    // Update location and marker immediately
    setState(() {
      _selectedLocation = location;
      _markers = {
        Marker(
          markerId: const MarkerId('selected'),
          position: location,
          infoWindow: InfoWindow(title: S.of(context).tapToSelectLocation),
        ),
      };
      _selectedAddress = 'Loading...'; // Show loading state
    });

    // Debounce geocoding API call
    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      try {
        final placemarks = await placemarkFromCoordinates(
          location.latitude,
          location.longitude,
        );

        if (placemarks.isNotEmpty && mounted) {
          final placemark = placemarks.first;
          setState(() {
            _selectedAddress =
                '${placemark.street ?? ''} ${placemark.subLocality ?? ''} '
                '${placemark.locality ?? ''} ${placemark.country ?? ''}';
          });
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _selectedAddress = 'Address not available';
          });
        }
      }
    });
  }

  void _onMapTap(LatLng location) {
    _updateSelectedLocation(location);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).mapTitle),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // Fixed Map
          Expanded(
            child: GoogleMap(
              mapType: MapType.normal,
              initialCameraPosition: _initialPosition,
              style: _mapStyle,
              onMapCreated: (GoogleMapController controller) {
                _controller = controller;
              },
              onTap: _onMapTap,
              markers: _markers,
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              zoomControlsEnabled: false,
              mapToolbarEnabled: false,
              compassEnabled: false,
              rotateGesturesEnabled: false,
              scrollGesturesEnabled: true,
              zoomGesturesEnabled: true,
              tiltGesturesEnabled: true,
              buildingsEnabled: true,
            ),
          ),

          // Scrollable Location Info Panel
          SingleChildScrollView(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Address Section
                  Text(
                    S.of(context).address,
                    style: AppTextStyles.bodyEmphasized,
                  ),
                  const SizedBox(height: 4),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.containerCornerRadius,
                      ),
                      border: Border.all(
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        _selectedAddress.isEmpty
                            ? 'Loading...'
                            : _selectedAddress,
                        style: AppTextStyles.bodyRegular,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Coordinates Section
                  Text(
                    S.of(context).coordinates,
                    style: AppTextStyles.bodyEmphasized,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).latitude,
                              style: AppTextStyles.captionMedium,
                            ),
                            const SizedBox(height: 4),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.surface,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.containerCornerRadius,
                                ),
                                border: Border.all(
                                  color: Theme.of(context).dividerColor,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Text(
                                  _selectedLocation.latitude.toStringAsFixed(6),
                                  style: AppTextStyles.footnoteMedium,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).longitude,
                              style: AppTextStyles.captionMedium,
                            ),
                            const SizedBox(height: 4),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.surface,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.containerCornerRadius,
                                ),
                                border: Border.all(
                                  color: Theme.of(context).dividerColor,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Text(
                                  _selectedLocation.longitude.toStringAsFixed(6),
                                  style: AppTextStyles.footnoteMedium,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _controller?.dispose();
    super.dispose();
  }
}
