
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:scoutaway/models/event.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> toggleFavorite(String userId, String eventId, bool isFavorite) async {
    final userEventRef = _db.collection('user_events');
    final query = userEventRef
        .where('user_id', isEqualTo: userId)
        .where('event_id', isEqualTo: eventId);

    if (isFavorite) {
      // Remove from favorites
      final doc = await query.limit(1).get();
      if (doc.docs.isNotEmpty) {
        await doc.docs.first.reference.delete();
      }
    } else {
      // Add to favorites
      await userEventRef.add({
        'user_id': userId,
        'event_id': eventId,
        'is_favourite': true,
      });
    }
  }

  Stream<bool> isFavoriteStream(String userId, String eventId) {
    return _db
        .collection('user_events')
        .where('user_id', isEqualTo: userId)
        .where('event_id', isEqualTo: eventId)
        .snapshots()
        .map((snapshot) => snapshot.docs.isNotEmpty);
  }

  Stream<List<Event>> getSavedEventsStream(String userId) {
    return _db
        .collection('user_events')
        .where('user_id', isEqualTo: userId)
        .snapshots()
        .asyncMap((snapshot) async {
      if (snapshot.docs.isEmpty) {
        return [];
      }
      final eventIds = snapshot.docs.map((doc) => doc['event_id'] as String).toList();
      final eventsSnapshot = await _db
          .collection('events')
          .where(FieldPath.documentId, whereIn: eventIds)
          .get();
      return eventsSnapshot.docs
          .map((doc) => Event.fromJson(doc.data()))
          .toList();
    });
  }
}
