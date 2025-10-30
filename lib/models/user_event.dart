import 'package:json_annotation/json_annotation.dart';

part 'user_event.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserEvent {
  final String docId;
  final String userId;
  final String eventId;
  final bool isFavourite;

  UserEvent({
    required this.docId,
    required this.userId,
    required this.eventId,
    required this.isFavourite,
  });

  factory UserEvent.fromJson(Map<String, dynamic> json) => _$UserEventFromJson(json);
  Map<String, dynamic> toJson() => _$UserEventToJson(this);
}
