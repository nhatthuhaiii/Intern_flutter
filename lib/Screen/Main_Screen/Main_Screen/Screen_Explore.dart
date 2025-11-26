import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:temp/Screen/Main_Screen/Login-Register/Screen_login.dart';
import 'package:temp/models/userFirebase.dart';
import 'package:temp/utils.dart';

class ScreenExplore extends StatefulWidget {
  const ScreenExplore({super.key});

  @override
  State<ScreenExplore> createState() => _ScreenExploreState();
}

class _ScreenExploreState extends State<ScreenExplore> {
  String? name;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   getNameCache();
  }
  Future<void> getNameCache() async{
    final pref = await SharedPreferences.getInstance();
    setState(() {
      name = pref.getString("name");
    });


  }


  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: SafeArea(
        child: Scaffold(
          drawer: Drawer(
            child: Selector<Utils,UserFirebase?>(builder: (BuildContext context, UserFirebase? value,Widget? child){
              return ListView(
                children: [
                  Container(
                    // color: Colors.red,
                    margin: EdgeInsets.only(left: 24.94, top: 45.28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          child: Image.asset("assets/avatar.png"),
                        ),
                        SizedBox(
                          height: 12.44,
                        ),
                        Text(
                          "${name}",
                          style: TextStyle(fontSize: 19),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 48),
                  Container(
                    margin: EdgeInsets.only(left: 31),
                    child: Column(
                      children: [
                        for (int i = 0; i < 9; i++)
                          Container(
                            margin: EdgeInsets.only(bottom: 33),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.person,
                                  size: 23,
                                ),
                                SizedBox(
                                  width: 14,
                                ),
                                Text(
                                  "Profile",
                                  style: TextStyle(fontSize: 16),
                                )
                              ],
                            ),
                          ),
                        InkWell(
                          onTap: () {
                            //final pref = SharedPreferences.getInstance();
                            setLoginStatus(false);

                           context.read<Utils>().logOut();
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Screen_login()));
                          },
                          child: Container(
                            child: Row(
                              children: [
                                Icon(
                                  Icons.login,
                                  size: 23,
                                ),
                                SizedBox(
                                  width: 14,
                                ),
                                Text(
                                  "Sign Out",
                                  style: TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 108,
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Container(
                      margin: EdgeInsets.only(bottom: 35, left: 26),
                      padding: EdgeInsets.only(left: 17, top: 13, bottom: 13),
                      height: 46,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Color(0x3300F8FF),
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/crown.png",
                            height: 20,
                            width: 20,
                          ),
                          SizedBox(
                            width: 11,
                          ),
                          Text(
                            "Upgrade Pro",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF00F8FF)),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              );


            }, selector: (BuildContext context, value){
              return value.userFirebase;
            }),
          ),
          appBar: AppBar(
            backgroundColor: Color(0xFF4A43EC),
            shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(20))),
            actions: [
              Container(
                margin: EdgeInsets.only(right: 24),
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Stack(children: [
                  Center(
                    child: Icon(
                      Icons.notifications_outlined,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  Positioned(
                      top: 7,
                      left: 20.5,
                      child: Container(
                        height: 12,
                        width: 12,
                        decoration: BoxDecoration(
                          color: Color(0xFF02E9FE),
                          borderRadius: BorderRadius.circular(50),
                          border:
                              Border.all(color: Color(0xFF524CE0), width: 2),
                        ),
                      ))
                ]),
              ),
            ],
            title: Center(
              child: Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Current Location",
                            style:
                                TextStyle(fontSize: 12, color: Colors.white70)),
                        IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.arrow_drop_down_outlined,
                              color: Colors.white,
                            ))
                      ],
                    ),
                    Text("New York, USA",
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                  ],
                ),
              ),
            ),
            centerTitle: true,
          ),
        ),
      ),
    );
  }

  Future<void> setLoginStatus(bool status) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('loginStatus', status);
  }
}
