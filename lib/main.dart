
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

  List<String> list = [
    "Explore Upcoming and Nearby Events",
    "We have Modern Event Calendar Feature",
    "To Look Up More Events \n or Activities Nearby By Map"
  ];
  int _counter =0;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _checkLogin();
  }
  Future<void> _checkLogin() async{
    final pref =  await SharedPreferences.getInstance();
    if(pref.getBool("loginStatus")==true) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Screen_Main(currentPage: NavigationPages.explore),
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

              return  Screen_Onboarding(context);


            }
        }


    )



      ;
  }
<<<<<<< HEAD
=======
  Widget Screen_Onboarding (BuildContext context){
    return SafeArea(
      child: Scaffold(

        body: Container(
          height: MediaQuery.of(context).size.height,
          width:MediaQuery.of(context).size.width,
          child: Stack(


            children: [
              Container(
                height: 475,
                width: 375,
                child: Container(
                  margin: EdgeInsets.only(left: 52.5,right: 52.5,top: 15.5),
                  child: Image.asset( _counter==0?"assets/Group 33331.png":_counter==1?"assets/Group 33332 .png":
                  "assets/Group 33331.png" ,
                    height:538.5,
                    width: 270,
                  ),
                ),
              ),


              Positioned(
                bottom: 0,
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(30)
                      )
                  ),
                  //margin: EdgeInsets.only(top: 461),
                  height: 288,
                  width:375,
                  child: Column(
                    children: [



                      if(_counter>=0  && _counter< list.length )
                        Container(
                          margin: EdgeInsets.only(left: 30,right: 30),
                          child: Column(
                            children: [
                              Column(
                                children: [
                                  Container(
                                    width: 295,
                                    height: 68,
                                    margin: EdgeInsets.only(left:40,top: 40,right: 40),
                                    child:
                                    Center(child: Center(child: Text(list[_counter], textAlign:TextAlign.center,style: TextStyle(fontSize: 22,height:1.0,color: Colors.white,),)))
                                    ,
                                  ),

                                  Container(
                                    width: 295,
                                    height: 50,
                                    margin:EdgeInsets.only(left: 40,top: 16,right: 40),
                                    child: Center(child: Text(" In publishing and graphic design, Lorem is a placeholder text commonly ",textAlign: TextAlign.center,style: TextStyle(color: Colors.white54),)),
                                  ),
                                ],
                              ),
                              Container(
                                height: 34,
                                width: 295,
                                margin:EdgeInsets.only(top: 10),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap:(){

                                        setState(() {
                                          _counter--;
                                        });
                                      },
                                      child: Text("Skip",style: TextStyle(color: _counter==0 ? Colors.white54:Colors.white,fontSize: 18),),
                                    ),

                                    Row(children: [
                                      for(int i =0;i<3;i++)
                                        Container(
                                          decoration: BoxDecoration(
                                              color: _counter==i? Colors.white:Colors.white54,
                                              borderRadius: BorderRadius.circular(60)

                                          ),
                                          height: 10,
                                          width: 10,
                                          margin: EdgeInsets.only(right: 10),

                                        )

                                    ],
                                    )


                                    ,
                                    InkWell(
                                      onTap: (){
                                        setState(() {
                                          _counter++;

                                        });
                                        if(_counter ==3 )
                                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Screen_login()));

                                      },
                                      child: Text("Next",style: TextStyle(color:Colors.white,fontSize: 18),),
                                    )

                                  ],

                                ),
                              )
                            ],
                          ),
                        )


                    ],

                  ),

                ),
              ),



            ],
          ),
        ),
        // This trailing comma makes auto-formatting nicer for build methods.
      ),
    );

  }
>>>>>>> ade0a66271e957e7d6e7886c8d8ddd534db6a7e3
}


