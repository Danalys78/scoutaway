import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:scoutaway/models/event.dart';
import 'package:scoutaway/widgets/event_card.dart';

class SavedEventsPage extends StatefulWidget {
  const SavedEventsPage({super.key});

  @override
  State<SavedEventsPage> createState() => _SavedEventsPageState();
}

class _SavedEventsPageState extends State<SavedEventsPage> {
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

  @override
  Widget build(BuildContext context) {
    if (_user == null || _user!.isAnonymous) {
      return Scaffold(
        appBar: AppBar(title: const Text('Saved Events')),
        body: const Center(
          child: Text('Please sign in to view your saved events.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Events'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('user_events')
            .where('user_id', isEqualTo: _user!.uid)
            .snapshots(),
        builder: (context, userEventsSnapshot) {
          if (userEventsSnapshot.hasError) {
            return Center(child: Text('Error: ${userEventsSnapshot.error}'));
          }

          if (userEventsSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final savedEventIds = userEventsSnapshot.data!.docs.map((doc) => doc['event_id'] as String).toList();

          if (savedEventIds.isEmpty) {
            return const Center(child: Text('No saved events yet.'));
          }

          return StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('events')
                .where(FieldPath.documentId, whereIn: savedEventIds)
                .snapshots(),
            builder: (context, eventsSnapshot) {
              if (eventsSnapshot.hasError) {
                return Center(child: Text('Error: ${eventsSnapshot.error}'));
              }

              if (eventsSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final savedEvents = eventsSnapshot.data!.docs
                  .map((doc) => Event.fromJson(doc.data() as Map<String, dynamic>))
                  .toList();

              return GridView.builder(
                padding: const EdgeInsets.all(16.0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1, // 1 across
                  mainAxisSpacing: 16.0,
                  childAspectRatio: 2.0, // Adjust as needed
                ),
                itemCount: savedEvents.length,
                itemBuilder: (context, index) {
                  final event = savedEvents[index];
                  return EventCard(event: event);
                },
              );
            },
          );
        },
      ),
    );
  }
}
