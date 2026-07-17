import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  String get uid => FirebaseAuth.instance.currentUser!.uid;

  Stream<QuerySnapshot> getNotes() {
    return firestore
        .collection("notes")
        .where("uid", isEqualTo: uid)
        .orderBy("pinned", descending: true)
        .orderBy("timestamp", descending: true)
        .snapshots();
  }

  Future addNote(String title, String description) async {
    return firestore.collection("notes").add({
      "title": title,
      "description": description,
      "uid": uid,
      "pinned": false,
      "timestamp": Timestamp.now(),
    });
  }

  Future deleteNote(String id) async {
    return firestore.collection("notes").doc(id).delete();
  }

  Future updateNote(String id, String title, String description) async {
    return firestore.collection("notes").doc(id).update({
      "title": title,
      "description": description,
    });
  }

  Future pinNote(String id, bool value) async {
    return firestore.collection("notes").doc(id).update({"pinned": value});
  }
}
