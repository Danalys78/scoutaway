// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Event _$EventFromJson(Map<String, dynamic> json) => Event(
  eventId: json['event_id'] as String,
  name: json['name'] as String,
  date: json['date'] as String,
  locationAddress: json['location_address'] as String,
  about: json['about'] as String,
  coverImageUrl: json['cover_image_url'] as String,
  logoUrl: json['logo_url'] as String,
  coordinates: (json['coordinates'] as List<dynamic>)
      .map((e) => (e as num).toDouble())
      .toList(),
  mapGeojsonUrl: json['map_geojson_url'] as String,
  mapFeaturesGeojsonUrl: json['map_features_geojson_url'] as String,
);

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
  'event_id': instance.eventId,
  'name': instance.name,
  'date': instance.date,
  'location_address': instance.locationAddress,
  'about': instance.about,
  'cover_image_url': instance.coverImageUrl,
  'logo_url': instance.logoUrl,
  'coordinates': instance.coordinates,
  'map_geojson_url': instance.mapGeojsonUrl,
  'map_features_geojson_url': instance.mapFeaturesGeojsonUrl,
};
