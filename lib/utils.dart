import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import 'package:google_sign_in/google_sign_in.dart';
class Utils{
  final FirebaseAuth _auth = FirebaseAuth.instance;
  // final GoogleSignIn _googleSignIn =GoogleSignIn();
  Future<bool> SignUpWithEmail(String email,String password) async{
    try{
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return true;
    }
    on FirebaseAuthException catch  (e){
      if(e.code =="email-already-in-use"){
        await _auth.signInWithEmailAndPassword(email: email, password: password);
        return true;
      }
    };
    return false;
  }
  Future<bool> SendPasswordResetEmail(String email) async{
    try{
     await _auth.sendPasswordResetEmail(email: email);

      return true;
    }
    catch(e){
      print(e);
      return false;
    }
    
  }
  Future<void> SaveOnCache(bool loginStatus, String email, String password)async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool("loginStatus", loginStatus);
    await pref.setString("email",email);
    await pref.setString("pass",password);
  }
  Future<void> LogOut() async{
     await _auth.signOut();

  }


  }







