import 'package:flutter/material.dart';
import 'package:scoutaway/models/event.dart';
import 'package:scoutaway/event_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EventCard extends StatefulWidget {
  final Event event;

  const EventCard({super.key, required this.event});

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  User? _user;

  @override
  void initState() {
    super.initState();
    _user = FirebaseAuth.instance.currentUser;
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (mounted) {
        setState(() {
          _user = user;
        });
      }
    });
  }

  void _toggleFavorite(bool isFavorite) async {
    if (_user == null || _user!.isAnonymous) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please sign in to save events as favorite.')),
      );
      return;
    }

    final userEventRef = FirebaseFirestore.instance.collection('user_events');
    final query = userEventRef
        .where('user_id', isEqualTo: _user!.uid)
        .where('event_id', isEqualTo: widget.event.eventId);

    if (isFavorite) {
      // Remove from favorites
      final doc = await query.limit(1).get();
      if (doc.docs.isNotEmpty) {
        await doc.docs.first.reference.delete();
      }
    } else {
      // Add to favorites
      await userEventRef.add({
        'user_id': _user!.uid,
        'event_id': widget.event.eventId,
        'is_favourite': true,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EventPage(event: widget.event),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Expanded(
              child: Image.network(
                widget.event.coverImageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.event.name,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    widget.event.date,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _user == null || _user!.isAnonymous
                          ? IconButton(
                              icon: const Icon(Icons.favorite_border),
                              onPressed: () => _toggleFavorite(false),
                            )
                          : StreamBuilder<QuerySnapshot>(
                              stream: FirebaseFirestore.instance
                                  .collection('user_events')
                                  .where('user_id', isEqualTo: _user!.uid)
                                  .where('event_id', isEqualTo: widget.event.eventId)
                                  .snapshots(),
                              builder: (context, snapshot) {
                                if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
                                  // Event is favorited
                                  return IconButton(
                                    icon: const Icon(Icons.favorite, color: Colors.red),
                                    onPressed: () => _toggleFavorite(true),
                                  );
                                } else {
                                  // Event is not favorited
                                  return IconButton(
                                    icon: const Icon(Icons.favorite_border),
                                    onPressed: () => _toggleFavorite(false),
                                  );
                                }
                              },
                            ),
                      IconButton(
                        icon: const Icon(Icons.share),
                        onPressed: () {
                          // TODO: Implement share event
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
