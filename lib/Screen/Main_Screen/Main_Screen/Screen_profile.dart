import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ScreenProfile extends StatefulWidget {
  const ScreenProfile({super.key});

  @override
  State<ScreenProfile> createState() => _ScreenProfileState();
}

class _ScreenProfileState extends State<ScreenProfile> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: Text("Profile "),
      ),
      body: Container(
        height: height,
        width: width,
        child: Column(
          children: [
            SizedBox(
              height: 29,
            ),
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/avatar.png"),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              "Name",
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              height: height * 51 / 812,
              width: width * 61 / 375,
              child: Row(
                children: [
                  Column(
                    children: [Text("350"), Text("following")],
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Divider(
                    color: Colors.black,
                    thickness: 1,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Column(
                    children: [Text("350"), Text("following")],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    ));
  }
}
