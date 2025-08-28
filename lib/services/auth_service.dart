// login / register / save user data to firestore

// firebase core / firebase_auth / cloud_firestore

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Register
  Future<String?> registerUser(
    String email,
    String password,
    String name,
  ) async {
    try {
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // save user data to firestore
      await _firestore.collection("users").doc(userCred.user!.uid).set({
        "name": name,
        "email": email,
        "createdAt": FieldValue.serverTimestamp(),
      });

      return null;
    } on FirebaseAuthException catch (error) {
      return error.message;
    }
  }

  // Login
  Future<String?> loginUser(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);

      return null;
    } on FirebaseAuthException catch (error) {
      return error.message;
    }
  }

  // Get User Data
  Future<Map<String, dynamic>?> getUserData() async {
    String uid = _auth.currentUser!.uid;
    DocumentSnapshot doc = await _firestore.collection("users").doc(uid).get();

    return doc.data() as Map<String, dynamic>?;
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }
}
