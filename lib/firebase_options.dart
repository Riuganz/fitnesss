import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => const FirebaseOptions(
    apiKey: "AIzaSyDvQEt_ya2lmXgnJApAQC6Qz3Z622zle1s",
    authDomain: "pitnes-69c64.firebaseapp.com",
    projectId: "pitnes-69c64",
    storageBucket: "pitnes-69c64.appspot.com", // perbaikan di sini juga!
    messagingSenderId: "889377307088",
    appId: "1:889377307088:web:b84449e4bc730ea319a1d5",

    // Tambahkan baris ini
    databaseURL: "https://pitnes-69c64-default-rtdb.asia-southeast1.firebasedatabase.app/",
  );
}
