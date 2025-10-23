import 'package:cloud_firestore/cloud_firestore.dart';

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

  factory UserEvent.fromJson(Map<String, dynamic> json) {
    return UserEvent(
      docId: json['doc_id'],
      userId: json['user_id'],
      eventId: json['event_id'],
      isFavourite: json['is_favourite'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'doc_id': docId,
      'user_id': userId,
      'event_id': eventId,
      'is_favourite': isFavourite,
    };
  }
}
