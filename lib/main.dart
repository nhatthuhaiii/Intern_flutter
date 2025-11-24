
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:temp/Main_Screen/Screen_main.dart';
import 'package:temp/OnBoarding/Screen_Orboarding.dart';

import 'Login-Register/Screen_login.dart';

import 'firebase_options.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
  );




  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key});





  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {




  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   _checkLogin();
  // }
  // Future<void> _checkLogin() async{
  //   final pref =  await SharedPreferences.getInstance();
  //   if(pref.getBool("loginStatus")==true) {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(
  //         builder: (context) => Screen_Main(currentPage: NavigationPages.explore),
  //       ),
  //     );
  //   });
  // }
  //
  // }
  Future<bool> _getLoginStatus() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getBool("loginStatus") ?? false;
  }


  @override
  Widget build(BuildContext context) {

    return FutureBuilder<bool>(future:_getLoginStatus() ,

        builder:(context,snapshot){

            if(snapshot.connectionState ==ConnectionState.waiting){
              return  Scaffold(  body: CircularProgressIndicator());
            }
            else
            if(snapshot.data == true){
              return Screen_Main(currentPage: NavigationPages.explore,);

            }
            else {
              return  ScreenOrboarding();

            }
        }


    )



      ;
  }
}


