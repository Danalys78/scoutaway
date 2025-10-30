import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:http/http.dart' as http;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class MapService {
  int _colorFromHex(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF" + hexColor;
    }
    return int.parse(hexColor, radix: 16);
  }

  Future<bool> loadPois(MapboxMap mapboxMap, String mapGeojsonUrl) async {
    try {
      final response = await http.get(Uri.parse(mapGeojsonUrl));
      if (response.statusCode == 200) {
        final geoJson = jsonDecode(response.body);
        final features = geoJson['features'] as List;
        final iconUrlToName = <String, String>{};
        int iconCounter = 0;

        for (var feature in features) {
          final properties = feature['properties'];
          if (properties != null) {
            final iconUrl = properties['iconUrl'] as String?;
            if (iconUrl != null && !iconUrlToName.containsKey(iconUrl)) {
              final iconResponse = await http.get(Uri.parse(iconUrl));
              if (iconResponse.statusCode == 200) {
                final Uint8List iconBytes = iconResponse.bodyBytes;
                final ui.Codec codec = await ui.instantiateImageCodec(iconBytes);
                final ui.FrameInfo frameInfo = await codec.getNextFrame();
                final MbxImage mbxImage = MbxImage(width: frameInfo.image.width, height: frameInfo.image.height, data: iconBytes);
                final imageName = 'icon-$iconCounter';
                iconCounter++;
                await mapboxMap.style.addStyleImage(imageName, 1.0, mbxImage, false, [], [], null);
                iconUrlToName[iconUrl] = imageName;
              }
            }
          }
        }

        for (var feature in features) {
          final properties = feature['properties'];
          if (properties != null) {
            final iconUrl = properties['iconUrl'] as String?;
            if (iconUrl != null) {
              properties['icon_name'] = iconUrlToName[iconUrl];
            }
          }
        }

        await mapboxMap.style.addSource(
          GeoJsonSource(
            id: 'poi-source',
            data: jsonEncode(geoJson),
          ),
        );

        await mapboxMap.style.addLayer(
          SymbolLayer(
            id: 'poi-layer',
            sourceId: 'poi-source',
            iconAnchor: IconAnchor.BOTTOM,
          ),
        );

        await mapboxMap.style.setStyleLayerProperty('poi-layer', 'icon-image', ['get', 'icon_name']);
        await mapboxMap.style.setStyleLayerProperty('poi-layer', 'icon-size', [
          'interpolate',
          ['linear'],
          ['zoom'],
          10,
          0.5,
          15,
          1,
          20,
          2,
        ]);
        await mapboxMap.style.setStyleLayerProperty('poi-layer', 'text-field', ['get', 'title']);
        await mapboxMap.style.setStyleLayerProperty('poi-layer', 'text-offset', [0.0, -2.0]);
        await mapboxMap.style.setStyleLayerProperty('poi-layer', 'text-color', 0xFF000000);

        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  Future<bool> loadFeatures(MapboxMap mapboxMap, String mapFeaturesGeojsonUrl) async {
    try {
      final response = await http.get(Uri.parse(mapFeaturesGeojsonUrl));
      if (response.statusCode == 200) {
        await mapboxMap.style.addSource(
          GeoJsonSource(
            id: 'feature-source',
            data: response.body,
          ),
        );

        await mapboxMap.style.addLayer(
          FillLayer(
            id: 'polygon-layer',
            sourceId: 'feature-source',
            filter: ['==', ['geometry-type'], 'Polygon'],
          ),
        );

        await mapboxMap.style.setStyleLayerProperty('polygon-layer', 'fill-color', ['to-color', ['get', 'fill_color']]);
        await mapboxMap.style.setStyleLayerProperty('polygon-layer', 'fill-opacity', ['get', 'fill_opacity']);

        await mapboxMap.style.addLayer(
          LineLayer(
            id: 'line-layer',
            sourceId: 'feature-source',
            filter: ['==', ['geometry-type'], 'LineString'],
          ),
        );

        await mapboxMap.style.setStyleLayerProperty('line-layer', 'line-color', ['to-color', ['get', 'line_color']]);
        await mapboxMap.style.setStyleLayerProperty('line-layer', 'line-width', ['get', 'lineWidth']);

        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
