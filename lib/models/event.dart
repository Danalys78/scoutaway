import 'package:json_annotation/json_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'event.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Event {
  final String eventId;
  final String name;
  final String date;
  final String locationAddress;
  final String about;
  final String coverImageUrl;
  final String logoUrl;
  final List<double> coordinates; // [latitude, longitude]
  final String mapGeojsonUrl;
  final String mapFeaturesGeojsonUrl;

  Event({
    required this.eventId,
    required this.name,
    required this.date,
    required this.locationAddress,
    required this.about,
    required this.coverImageUrl,
    required this.logoUrl,
    required this.coordinates,
    required this.mapGeojsonUrl,
    required this.mapFeaturesGeojsonUrl,
  });

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
  Map<String, dynamic> toJson() => _$EventToJson(this);
}
