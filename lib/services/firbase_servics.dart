import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hydra/widgets/snack_bars.dart';

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<User?> signUpWithEmailAndPassword(
      BuildContext context, String email, String password) async {
    try {
      UserCredential credential =
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return credential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        ScaffoldMessenger.of(context).showSnackBar(
          errorSnackBar('The email address is already in use.'),
        );
      } else {
        print(e);
        ScaffoldMessenger.of(context).showSnackBar(
          errorSnackBar('An error occurred: ${e.code}'),
        );
      }
    }
    return null;
  }

  Future<void> saveUserData(User user, String name, String email, String contact, String nic) async {
    await _firestore.collection('users').doc(user.uid).set({
      'name': name,
      'email': email,
      'contact': contact,
      'nic': nic,
    });
  }

  Future<User?> signInWithEmailAndPassword(
      BuildContext context, String email, String password) async {
    try {
      UserCredential credential =
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return credential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found' || e.code == 'wrong-password') {
        ScaffoldMessenger.of(context).showSnackBar(
          errorSnackBar('Invalid email or password.'),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          errorSnackBar('An error occurred: ${e.code}'),
        );
      }
    }
    return null;
  }
}
