import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:temp/models/userFirebase.dart';

//import 'package:google_sign_in/google_sign_in.dart';
class Utils extends ChangeNotifier {
  UserFirebase? userFirebase;
  bool isRenderOverlay = false;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // final GoogleSignIn _googleSignIn =GoogleSignIn();
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  Future<bool> SignUpWithEmail(
      {required String email, required String password, String? name}) async {
    try {
      UserFirebase? item =
          await readFirebaseGetUser(email: email, password: password);

      if (item!.email == null) {
        return false;
      } else {
        _auth.signInWithEmailAndPassword(email: email, password: password);

        userFirebase = item;
        saveOnCache(true, item.email!, item.pass!, item.name!);
        print(" ${userFirebase!.name} + login firebase thanh cong");
        notifyListeners();
        return true;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);

      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<void> saveOnCache(
      bool loginStatus, String email, String password,String name) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool("loginStatus", loginStatus);
    await pref.setString("email", email);
    await pref.setString("pass", password);
    await pref.setString("name",name);
  }

  Future<void> logOut() async {
    await _auth.signOut();
    clear();
  }

  Future<bool> writeFirebase(
      {required String email,
      required String password,
      required String name}) async {
    try {
      await _firebaseFirestore.collection("users").add({
        'email': email,
        'name': name,
        'pass': password,
      });

      await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      print(email + " dang ky firebase thanh cong");
      return true;
    } catch (e) {
      print("Error register" + e.toString());
      return false;
    }
  }

  Future<UserFirebase?> readFirebaseGetUser(
      {required String email, required String password}) async {
    try {
      QuerySnapshot querySnapshot = await _firebaseFirestore
          .collection('users')
          .where('email', isEqualTo: email)
          .where('pass', isEqualTo: password)
          .get();
      if (querySnapshot.docs.isNotEmpty) {
        final doc = querySnapshot.docs.first;
        final user = doc.data() as Map<String, dynamic>;

        print("cong nhat " + UserFirebase.fromJson(user).toString());
        UserFirebase a = UserFirebase.fromJson(user);

        notifyListeners();
        return a;
      } else {
        print("No user found with the provided email and password.");
        return null;
      }
    } catch (e) {
      print("Error login" + e.toString());
      return null;
    }
  }

  clear() {
    userFirebase = null!;
    notifyListeners();
  }

  void setFlag({bool render = true}) {
    isRenderOverlay = !isRenderOverlay;

    if (render) {
      notifyListeners();
    }
  }
}
