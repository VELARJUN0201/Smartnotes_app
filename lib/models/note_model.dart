import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  final String id;
  final String title;
  final String description;
  final bool pinned;
  final Timestamp timestamp;

  NoteModel({
    required this.id,
    required this.title,
    required this.description,
    required this.pinned,
    required this.timestamp,
  });

  factory NoteModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return NoteModel(
      id: doc.id,
      title: data["title"],
      description: data["description"],
      pinned: data["pinned"],
      timestamp: data["timestamp"],
    );
  }
}
