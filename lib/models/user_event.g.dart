// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserEvent _$UserEventFromJson(Map<String, dynamic> json) => UserEvent(
  docId: json['doc_id'] as String,
  userId: json['user_id'] as String,
  eventId: json['event_id'] as String,
  isFavourite: json['is_favourite'] as bool,
);

Map<String, dynamic> _$UserEventToJson(UserEvent instance) => <String, dynamic>{
  'doc_id': instance.docId,
  'user_id': instance.userId,
  'event_id': instance.eventId,
  'is_favourite': instance.isFavourite,
};
