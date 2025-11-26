import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_Home.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_main.dart';
import 'package:timer_count_down/timer_count_down.dart';

class ScreenVerifi extends StatefulWidget {
  ScreenVerifi({super.key, required this.email});
  String? email;
  @override
  State<ScreenVerifi> createState() => _ScreenVerifiState();
}

class _ScreenVerifiState extends State<ScreenVerifi> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
        child: GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(),
        body: Container(
          height: height,
          width: width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),
              Container(
                  margin: EdgeInsets.only(left: 29),
                  child: Text(
                    "Verification",
                    style: TextStyle(fontSize: 24),
                  )),
              SizedBox(
                height: 12,
              ),
              Container(
                  margin: EdgeInsets.only(left: 29),
                  child: Text(
                    "We've  send you the verification code \non: " +
                        widget.email!,
                    style: TextStyle(fontSize: 15),
                  )),
              SizedBox(
                height: 27,
              ),
              Container(
                margin: EdgeInsets.only(left: 30),
                child: OtpTextField(
                  margin: EdgeInsets.only(right: 24),
                  fieldHeight: 55,
                  fieldWidth: 55,
                  numberOfFields: 4,
                  showFieldAsBox: true,
                  borderColor: Colors.black,
                  focusedBorderColor: Colors.blueAccent,
                  textStyle: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 40,
              ),
              Container(
                margin: EdgeInsets.only(left: 52, right: 52),
                height: height * 58 / 812,
                width: width * 271 / 375,
                decoration: BoxDecoration(
                    color: Color(0xFF5669FF),
                    borderRadius: BorderRadius.circular(10)),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => Screen_Main(
                                  currentPage: NavigationPages.explore,
                                )));
                  },
                  child: Row(
                    children: [
                      Spacer(),
                      Text(
                        "CONTINUE",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      Spacer(),
                      Container(
                          // height: 30,
                          // width: 30,
                          decoration: BoxDecoration(
                              color: Color(0xFF3D56F0),
                              borderRadius: BorderRadius.circular(30)),
                          margin:
                              EdgeInsets.only(right: 14, top: 14, bottom: 14),
                          child: Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 26,
                          ))
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Container(
                margin: EdgeInsets.only(left: 114),
                child: Row(
                  children: [
                    Text(
                      "Re-send code: 00 : ",
                      style: TextStyle(fontSize: 15),
                    ),
                    Countdown(
                      // controller: _controller,
                      seconds: 20,
                      build: (_, double time) => Text(
                        time.toInt().toString(),
                        style:
                            TextStyle(fontSize: 15, color: Colors.blueAccent),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    ));
  }
}
