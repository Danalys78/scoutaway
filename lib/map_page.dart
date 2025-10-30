import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:scoutaway/models/event.dart';
import 'package:scoutaway/services/map_service.dart';

class MapPage extends StatefulWidget {
  final Event event;

  const MapPage({super.key, required this.event});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapService _mapService = MapService();
  MapboxMap? _mapboxMap;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _onMapCreated(MapboxMap mapboxMap) async {
    _mapboxMap = mapboxMap;
    _mapboxMap!.setCamera(
      CameraOptions(
        center: Point(
          coordinates: Position(
            widget.event.coordinates[0],
            widget.event.coordinates[1],
          ),
        ),
        zoom: 15.0,
        pitch: 60.0,
      ),
    );
  }

  void _onMapLoaded(MapLoadedEventData data) async {
    final poisSuccess = await _mapService.loadPois(
      _mapboxMap!,
      widget.event.mapGeojsonUrl,
    );
    if (!poisSuccess && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error loading points of interest.')),
      );
    }

    final featuresSuccess = await _mapService.loadFeatures(
      _mapboxMap!,
      widget.event.mapFeaturesGeojsonUrl,
    );
    if (!featuresSuccess && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error loading map features.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MapWidget(
        onMapCreated: _onMapCreated,
        onMapLoadedListener: _onMapLoaded,
        styleUri: MapboxStyles.MAPBOX_STREETS,
      ),
    );
  }
}
