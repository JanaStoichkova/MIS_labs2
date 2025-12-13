import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('Web not configured. Run flutterfire configure for web or remove web support.');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError('iOS not configured.');
      case TargetPlatform.macOS:
        throw UnsupportedError('macOS not configured.');
      case TargetPlatform.windows:
        throw UnsupportedError('Windows not configured.');
      case TargetPlatform.linux:
        throw UnsupportedError('Linux not configured.');
      default:
        throw UnsupportedError('DefaultFirebaseOptions are not supported for this platform.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC9cK0malX_zs6c1BTkszcdlh43CHRENXk',
    appId: '1:435476889292:android:6888645b3845d78f304c69', // looks like: 1:1234567890:android:abc...
    messagingSenderId: '435476889292',
    projectId: 'meals-application-868fe',
    storageBucket: 'meals-application-868fe.firebasestorage.app', // often: project-id.appspot.com
  );
}
