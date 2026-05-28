import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

import '../utils/firebase_error_mapper.dart';

class StorageService {
  StorageService(this._storage);

  final FirebaseStorage _storage;

  Future<String> uploadUserAudio({
    required String uid,
    required String fileName,
    required Uint8List bytes,
  }) async {
    try {
      final ref = _storage.ref('users/$uid/audio/$fileName');
      final result = await ref.putData(bytes);
      return await result.ref.getDownloadURL();
    } on FirebaseException catch (error) {
      throw mapFirebaseError(error);
    }
  }
}
