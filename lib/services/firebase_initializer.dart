import 'package:firebase_core/firebase_core.dart';

import '../firebase_options.dart';
import '../utils/firebase_error_mapper.dart';

class FirebaseInitializer {
  const FirebaseInitializer();

  Future<FirebaseApp> initialize() async {
    try {
      return await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } on FirebaseException catch (error) {
      throw mapFirebaseError(error);
    }
  }
}
