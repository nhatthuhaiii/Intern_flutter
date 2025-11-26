import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_main.dart';

import 'package:temp/Screen/Main_Screen/OnBoarding/Screen_Orboarding.dart';
import 'package:temp/utils.dart';

import 'Screen/Main_Screen/Login-Register/Screen_login.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<Utils>(create: (context) => Utils()),
      ],
      child: MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        debugShowCheckedModeBanner: false,
        home: MyHomePage(),
      ),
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

  // List<String> list = [
  //   "Explore Upcoming and Nearby Events",
  //   "We have Modern Event Calendar Feature",
  //   "To Look Up More Events \n or Activities Nearby By Map"
  // ];
  // int _counter =0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    final pref = await SharedPreferences.getInstance();
    if (pref.getBool("loginStatus") == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                Screen_Main(currentPage: NavigationPages.explore),
          ),
        );
      });
    }
  }

  Future<bool> _getLoginStatus() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getBool("loginStatus") ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
        future: _getLoginStatus(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(body: CircularProgressIndicator());
          } else if (snapshot.data == true) {
            return Screen_Main(
              currentPage: NavigationPages.explore,
            );
          } else {
            return Screen_login();
          }
        });
  }
}
