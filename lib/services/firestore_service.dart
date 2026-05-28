import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/firebase_error_mapper.dart';

class FirestoreService {
  FirestoreService(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get users {
    return _firestore.collection('users');
  }

  Future<void> upsertUser(String uid, Map<String, dynamic> data) async {
    try {
      await users.doc(uid).set(data, SetOptions(merge: true));
    } on FirebaseException catch (error) {
      throw mapFirebaseError(error);
    }
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> watchUser(String uid) {
    return users.doc(uid).snapshots();
  }
}
