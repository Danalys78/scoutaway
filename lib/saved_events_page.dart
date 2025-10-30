import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:scoutaway/services/authentication_service.dart';
import 'package:scoutaway/services/firestore_service.dart';
import 'package:scoutaway/models/event.dart';
import 'package:scoutaway/widgets/event_card.dart';

class SavedEventsPage extends StatelessWidget {
  const SavedEventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<User?>();
    final firestoreService = FirestoreService();

    if (user == null || user.isAnonymous) {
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
      body: StreamBuilder<List<Event>>(
        stream: firestoreService.getSavedEventsStream(user.uid),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final savedEvents = snapshot.data ?? [];

          if (savedEvents.isEmpty) {
            return const Center(child: Text('No saved events yet.'));
          }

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
      ),
    );
  }
}
