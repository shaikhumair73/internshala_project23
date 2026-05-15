import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> addTask(String title, String description) async {
  User? user = FirebaseAuth.instance.currentUser;

  await FirebaseFirestore.instance.collection("tasks").add({
    "title": title,
    "description": description,
    "userId": user!.uid,
    "createdAt": Timestamp.now(),
  });
}
