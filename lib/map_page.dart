import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:scoutaway/models/event.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:typed_data';
import 'dart:developer';
import 'dart:async';

class MapPage extends StatefulWidget {
  final Event event;

  const MapPage({super.key, required this.event});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  MapboxMap? mapboxMap;
  PointAnnotationManager? _pointAnnotationManager;
  double _currentZoom = 15.0;

  @override
  void initState() {
    super.initState();
  }

  double _getIconSizeForZoom(double zoom) {
    double size;
    if (zoom < 12) {
      size = 0.05; // Very small icons for far zoom
    } else if (zoom < 16) {
      size = 1; // Small icons for medium zoom
    } else if (zoom < 18) {
      size = 2; // Medium icons for closer zoom
    } else {
      size = 3; // Large icons for very close zoom
    }
    log('Zoom: $zoom, Icon Size: $size');
    return size;
  }

  Future<void> _loadGeoJsonAndAddPois() async {
    if (mapboxMap == null || _pointAnnotationManager == null) return;

    // Clear existing annotations before adding new ones
    await _pointAnnotationManager!.deleteAll();

    log('Fetching GeoJSON from: ${widget.event.mapGeojsonUrl}');
    try {
      final response = await http.get(Uri.parse(widget.event.mapGeojsonUrl));
      if (response.statusCode == 200) {
        log(
          'GeoJSON fetched successfully. Status Code: ${response.statusCode}',
        );
        final geoJson = jsonDecode(response.body);
        final features = geoJson['features'] as List;
        log('Number of GeoJSON features: ${features.length}');

        for (var feature in features) {
          final geometry = feature['geometry'];
          final properties = feature['properties'];

          if (geometry['type'] == 'Point' && properties != null) {
            final coordinates = geometry['coordinates'] as List<dynamic>;
            final iconUrl = properties['iconUrl'] as String?;
            final title = properties['title'] as String?;

            if (iconUrl != null) {
              log('Fetching icon from: $iconUrl');
              try {
                final iconResponse = await http.get(Uri.parse(iconUrl));
                if (iconResponse.statusCode == 200) {
                  log(
                    'Icon fetched successfully. Status Code: ${iconResponse.statusCode}',
                  );
                  final ByteData bytes = iconResponse.bodyBytes.buffer
                      .asByteData();
                  final Uint8List iconBytes = bytes.buffer.asUint8List();

                  _pointAnnotationManager!.create(
                    PointAnnotationOptions(
                      geometry: Point(
                        coordinates: Position(coordinates[0], coordinates[1]),
                      ),
                      image: iconBytes,
                      iconSize: _getIconSizeForZoom(_currentZoom),
                      textField: title,
                      textOffset: [0.0, -2.0],
                      textColor: 0xFF000000,
                      iconAnchor: IconAnchor.BOTTOM,
                    ),
                  );
                  log(
                    'POI added: $title at ${coordinates[0]}, ${coordinates[1]}',
                  );
                } else {
                  log(
                    'Failed to fetch icon. Status Code: ${iconResponse.statusCode}',
                  );
                }
              } catch (e) {
                log('Error fetching icon: $e');
              }
            }
          } else {
            log('POI has no iconUrl property.');
          }
        }
      } else {
        log('Failed to fetch GeoJSON. Status Code: ${response.statusCode}');
      }
    } catch (e) {
      log('Error fetching GeoJSON: $e');
    }
  }

  void _onCameraChanged(CameraChangedEventData data) {
    if (_currentZoom != data.cameraState.zoom) {
      setState(() {
        _currentZoom = data.cameraState.zoom;
      });
      log('Zoom level changed to: $_currentZoom. Re-adding POIs.');
      _loadGeoJsonAndAddPois(); // Re-add POIs with updated icon sizes
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  _onMapCreated(MapboxMap mapboxMap) async {
    this.mapboxMap = mapboxMap;
    _pointAnnotationManager = await mapboxMap.annotations
        .createPointAnnotationManager();

    _currentZoom = 15.0; // Explicitly set initial zoom
    mapboxMap.setCamera(
      CameraOptions(
        center: Point(
          coordinates: Position(
            widget.event.coordinates[0],
            widget.event.coordinates[1],
          ),
        ),
        zoom: _currentZoom,
        pitch: 60.0,
      ),
    );
    log('Initial map zoom set to: $_currentZoom');

    _loadGeoJsonAndAddPois();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MapWidget(
        onMapCreated: _onMapCreated,
        onCameraChangeListener: _onCameraChanged,
        styleUri: MapboxStyles.MAPBOX_STREETS,
      ),
    );
  }
}
