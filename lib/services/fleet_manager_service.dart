import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FleetManagerService {
  static Future<String?> getCurrentGroupId() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return null;
    }

    final snapshot = await FirebaseFirestore.instance
        .collection('fleet_managers')
        .doc(user.uid)
        .collection('groups')//b6825e33-15cd-455c-aaaa-6b9da4ccedd7
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) {
      return null;
    }

    return snapshot.docs.first.id;
  }
}