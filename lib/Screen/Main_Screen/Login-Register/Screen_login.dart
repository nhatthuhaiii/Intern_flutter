import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:temp/Screen/Main_Screen/Login-Register/Screen_Register.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_main.dart';
import 'package:temp/utils.dart';

import 'Screen_resetpass.dart';
import 'Screen_verifi.dart';

class Screen_login extends StatefulWidget {
  const Screen_login({super.key});

  @override
  State<Screen_login> createState() => _Screen_loginState();
}

class _Screen_loginState extends State<Screen_login> {
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  bool loginStatus = false;

  bool showpass = true;
  bool rememberme = false;
  Future<void> saveOnCache(
      bool loginStatus, String email, String password) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool("loginStatus", loginStatus);
    await pref.setString("email", email);
    await pref.setString("pass", password);
    await pref.setBool("isFirst", true);
  }

  Future<void> readOnCache() async {
    final pref = await SharedPreferences.getInstance();
    if (pref.getString("email").toString().isNotEmpty &&
        pref.getString("pass").toString().isNotEmpty) {
      setState(() {
        loginStatus = true;

        email.text = pref.getString("email") ?? "";
        pass.text = pref.getString("pass") ?? "";
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readOnCache();
    print(loginStatus);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    email.dispose();
    pass.dispose();
  }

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
          body: Container(
            height: height,
            width: width,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                      margin: EdgeInsets.only(left: 115, right: 98, top: 73),
                      child: Image.asset(
                        "assets/Group 33499.png",
                        height: height * 114 / 812,
                        width: width * 162 / 375,
                      )),
                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                            margin:
                                EdgeInsets.only(left: 29, top: 30, bottom: 21),
                            child: Text(
                              "Sign in",
                              style: TextStyle(fontSize: 24),
                            )),
                        // Container(
                        //   height: 56,
                        //   width: 317,
                        //   margin: EdgeInsets.only(left: 28,right: 30,bottom: 19),
                        //
                        //   decoration: BoxDecoration(
                        //     border: Border.all(color: Colors.black38),
                        //     borderRadius: BorderRadius.circular(10.0)
                        //   ),
                        //   child: Row(
                        //     children: [
                        //
                        //       Container(
                        //         padding: const EdgeInsets.only(left: 15,top: 17,bottom: 17,right: 14),
                        //         decoration: BoxDecoration(
                        //           borderRadius: BorderRadius.circular(10),
                        //         ),
                        //         child: const Icon(
                        //           Icons.mail_outlined,
                        //           size: 22,
                        //           color: Colors.grey,
                        //         ),
                        //       ),
                        //
                        //
                        //
                        //       // TextFormField
                        //       Container(
                        //         height: 13.56,
                        //         width: 219.12,
                        //         margin: EdgeInsets.only(top: 18.74,bottom: 18.74),
                        //         child: TextFormField(
                        //           controller: email,
                        //           validator: (value) {
                        //             if (value == null || value.isEmpty) {
                        //               return 'Vui lòng nhập email'; // thông báo lỗi
                        //             }
                        //             return null; // hợp lệ
                        //           },
                        //           style: const TextStyle(
                        //             fontSize: 14,
                        //             color: Colors.black  ,
                        //           ),
                        //
                        //           decoration: const InputDecoration(
                        //             hintText: "abc@email.com",
                        //
                        //             hintStyle: TextStyle(fontSize: 14,color: Color(0xFF747688)),
                        //
                        //             border: InputBorder.none,
                        //           ),
                        //           keyboardType: TextInputType.emailAddress,
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),

                        // Container(
                        //   margin:EdgeInsets.only(left: 28,right: 30,bottom: 19),
                        //   padding: EdgeInsets.only(left: 15,bottom: 17,top: 17),
                        //   width: 317,
                        //   height: 56,
                        //   decoration: BoxDecoration(
                        //     border: Border.all(color: Colors.black38)
                        //     ,borderRadius: BorderRadius.circular(10)
                        //   ),
                        //   child: TextFormField(
                        //     controller: email,
                        //
                        //     decoration:  InputDecoration(
                        //         border: InputBorder.none,
                        //       icon:Icon(Icons.message_outlined),
                        //       // hint: Text("abc@gmail.com")
                        //     ),
                        //     validator: (String? value) {
                        //       return (value != null && value.contains('@')) ? 'Do not use the @ char.' : null;
                        //     },
                        //   ),
                        // ),
                        Container(
                          height: height * 56 / 812,
                          width: width * 317 / 375,
                          margin:
                              EdgeInsets.only(left: 28, right: 30, bottom: 20),
                          child: TextField(
                            controller: email,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              hintText: "abc@gmail.com",
                              hintStyle: TextStyle(
                                  fontSize: 14, color: Color(0xFF747688)),
                              contentPadding: EdgeInsets.only(
                                  left: 15, top: 17, bottom: 17),
                              prefixIcon: Icon(
                                Icons.mail_outline_sharp,
                                color: Color(0xFF747688),
                              ),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                  borderSide:
                                      BorderSide(color: Color(0xFF747688))),
                            ),
                          ),
                        ),
                        // child: Row(
                        //   children: [
                        //
                        //     Container(
                        //
                        //       decoration: BoxDecoration(
                        //         borderRadius: BorderRadius.circular(10),
                        //       ),
                        //       child: const Icon(
                        //         Icons.lock_outline,
                        //         size: 22,
                        //         color: Colors.grey,
                        //       ),
                        //     ),
                        //
                        //       SizedBox(width: 14,),
                        //
                        //     // TextFormField
                        //     // Container(
                        //     //   height: 13.56,
                        //     //    width: 219.12,
                        //     // //  margin: EdgeInsets.only(top: 18.74,bottom: 18.74),
                        //     //   child: TextFormField(
                        //     //     obscureText: showpass,
                        //     //     controller: pass,
                        //     //     validator: (value) {
                        //     //       if (value == null || value.isEmpty) {
                        //     //         return 'Vui lòng nhập mật khẩu'; // thông báo lỗi
                        //     //       }
                        //     //       return null; // hợp lệ
                        //     //     },
                        //     //     style: TextStyle(
                        //     //       fontSize: 14,
                        //     //       color: Colors.black,
                        //     //     ),
                        //     //
                        //     //     decoration: InputDecoration(
                        //     //       hintText: "Your Password",
                        //     //
                        //     //       hintStyle:  TextStyle(fontSize: 14,color: Color(0xFF747688)),
                        //     //       border: InputBorder.none,
                        //     //     ),
                        //     //
                        //     //
                        //     //   ),
                        //     // ),
                        //     SizedBox(width: 7,),
                        //     // InkWell(
                        //     //   onTap: (){
                        //     //     setState(() {
                        //     //       showpass=!showpass;
                        //     //     });
                        //     //   },
                        //     //   child: Container(
                        //     //    // margin:  EdgeInsets.only(top: 16,bottom: 16,right: 4),
                        //     //     decoration: BoxDecoration(
                        //     //       borderRadius: BorderRadius.circular(10),
                        //     //     ),
                        //     //     child:  Icon(pass.value =="" ? Icons.visibility_off:showpass ? Icons.visibility : Icons.visibility_off,
                        //     //       size: 24,
                        //     //       color: Colors.grey,
                        //     //     ),
                        //     //   ),
                        //     // )
                        //   ],
                        // ),

                        Container(
                          height: height * 56 / 812,
                          width: width * 317 / 375,
                          margin:
                              EdgeInsets.only(left: 28, right: 30, bottom: 20),

                          child: TextField(
                            controller: pass,
                            obscureText: showpass,
                            decoration: InputDecoration(
                                hintText: "Your Password",
                                hintStyle: TextStyle(
                                    fontSize: 14, color: Color(0xFF747688)),
                                contentPadding: EdgeInsets.only(
                                    left: 15, top: 17, bottom: 17),
                                prefixIcon: Icon(Icons.lock_outline,
                                    color: Color(0xFF747688)),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                    borderSide:
                                        BorderSide(color: Color(0xFF747688))),
                                suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        showpass = !showpass;
                                      });
                                    },
                                    icon: showpass
                                        ? Icon(Icons.visibility,
                                            color: Color(0xFF747688))
                                        : Icon(
                                            Icons.visibility_off,
                                            color: Color(0xFF747688),
                                          ))),
                          ),
                          // child: Row(
                          //   children: [
                          //
                          //     Container(
                          //
                          //       decoration: BoxDecoration(
                          //         borderRadius: BorderRadius.circular(10),
                          //       ),
                          //       child: const Icon(
                          //         Icons.lock_outline,
                          //         size: 22,
                          //         color: Colors.grey,
                          //       ),
                          //     ),
                          //
                          //       SizedBox(width: 14,),
                          //
                          //     // TextFormField
                          //     // Container(
                          //     //   height: 13.56,
                          //     //    width: 219.12,
                          //     // //  margin: EdgeInsets.only(top: 18.74,bottom: 18.74),
                          //     //   child: TextFormField(
                          //     //     obscureText: showpass,
                          //     //     controller: pass,
                          //     //     validator: (value) {
                          //     //       if (value == null || value.isEmpty) {
                          //     //         return 'Vui lòng nhập mật khẩu'; // thông báo lỗi
                          //     //       }
                          //     //       return null; // hợp lệ
                          //     //     },
                          //     //     style: TextStyle(
                          //     //       fontSize: 14,
                          //     //       color: Colors.black,
                          //     //     ),
                          //     //
                          //     //     decoration: InputDecoration(
                          //     //       hintText: "Your Password",
                          //     //
                          //     //       hintStyle:  TextStyle(fontSize: 14,color: Color(0xFF747688)),
                          //     //       border: InputBorder.none,
                          //     //     ),
                          //     //
                          //     //
                          //     //   ),
                          //     // ),
                          //     SizedBox(width: 7,),
                          //     // InkWell(
                          //     //   onTap: (){
                          //     //     setState(() {
                          //     //       showpass=!showpass;
                          //     //     });
                          //     //   },
                          //     //   child: Container(
                          //     //    // margin:  EdgeInsets.only(top: 16,bottom: 16,right: 4),
                          //     //     decoration: BoxDecoration(
                          //     //       borderRadius: BorderRadius.circular(10),
                          //     //     ),
                          //     //     child:  Icon(pass.value =="" ? Icons.visibility_off:showpass ? Icons.visibility : Icons.visibility_off,
                          //     //       size: 24,
                          //     //       color: Colors.grey,
                          //     //     ),
                          //     //   ),
                          //     // )
                          //   ],
                          // ),
                        ),
                        // Container(
                        //   padding: EdgeInsets.all(5),
                        //   width: 350,
                        //   decoration: BoxDecoration(
                        //       border: Border.all(color: Colors.black38)
                        //       ,borderRadius: BorderRadius.circular(10)
                        //   ),
                        //   child: TextFormField(
                        //
                        //     controller: pass,
                        //     obscureText: showpass,
                        //       decoration:  InputDecoration(
                        //
                        //           icon:Icon(Icons.lock_outline),
                        //           border: InputBorder.none,
                        //           // hint: Text("your password"),
                        //           suffixIcon: IconButton(onPressed: (){
                        //          setState(() {
                        //            showpass= !showpass;
                        //          });
                        //           }, icon:  Icon(showpass ? Icons.visibility : Icons.visibility_off,)
                        //           )
                        //       )
                        //
                        //
                        //   ),
                        // ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 28),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Remember me
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Transform.scale(
                                    scale: 0.65,
                                    child: Switch(
                                      activeColor: Colors.blue,
                                      value: loginStatus,
                                      onChanged: (bool value) {
                                        setState(() {
                                          loginStatus = value;
                                          rememberme = value;

                                          if (rememberme) {
                                            saveOnCache(
                                                true, email.text, pass.text);
                                          } else {
                                            saveOnCache(false, "", "");
                                          }
                                        });
                                      },
                                    ),
                                  ),
                                  Text(
                                    "Remember me",
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ],
                              ),
                              // Forgot Password
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ScreenResetpass(),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Forgot PassWord?",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(
                          height: 18,
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 52, right: 52),
                          height: height * 58 / 812,
                          width: width * 271 / 375,
                          decoration: BoxDecoration(
                              color: (email.text.isNotEmpty &&
                                      pass.text.isNotEmpty)
                                  ? Color(0xFF5669FF)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(10)),
                          child: InkWell(
                            onTap: () async {
                              if (pass.text.isEmpty || email.text.isEmpty) {
                                SnackBar a = SnackBar(
                                    content:
                                        Text("Account and Password not null "));
                                ScaffoldMessenger.of(context).showSnackBar(a);
                                return;
                              }



                              bool success = false;


                              success = await context.read<Utils>().SignUpWithEmail(email: email.text, password: pass.text);


                              print(success);

                              if (success == true) {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ScreenVerifi(
                                              email: email.text,
                                            )));
                              } else {
                                SnackBar a = SnackBar(
                                    content: Text("Email or pass incorrect"));
                                ScaffoldMessenger.of(context).showSnackBar(a);
                              }
                            },
                            child: Row(
                              children: [
                                Container(
                                    margin: EdgeInsets.only(
                                        top: 18, bottom: 19, left: 102),
                                    child: Text(
                                      "SIGN IN",
                                      style: TextStyle(
                                          color: (email.text.isNotEmpty &&
                                                  pass.text.isNotEmpty)
                                              ? Colors.white
                                              : Colors.black),
                                    )),
                                Spacer(),
                                Container(
                                    decoration: BoxDecoration(
                                        color: (email.text.isNotEmpty &&
                                                pass.text.isNotEmpty)
                                            ? Color(0xFF3D56F0)
                                            : Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(40)),
                                    //   padding: EdgeInsets.all(8),
                                    margin: EdgeInsets.only(
                                        right: 14, top: 14, bottom: 14),
                                    child: Icon(
                                      Icons.arrow_forward,
                                      color: (email.text.isNotEmpty &&
                                              pass.text.isNotEmpty
                                          ? Colors.white
                                          : Colors.black),
                                      size: 26,
                                    ))
                              ],
                            ),
                          ),
                        ),

                        SizedBox(
                          height: 34,
                        ),
                        Center(
                            child: Text(
                          "OR",
                          style: TextStyle(fontSize: 16),
                        )),
                        SizedBox(
                          height: 5,
                        ),
                        InkWell(
                          onTap: () {},
                          child: Container(
                            margin: EdgeInsets.only(left: 40),
                            height: height * 56 / 812,
                            width: width * 295 / 375,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.0),
                                border: Border.all(color: Colors.black12)),
                            padding: EdgeInsets.only(left: 60),
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/Group 18559 (1).png",
                                  height: 26,
                                  width: 26,
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(" Log in with Google")
                              ],
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 78, top: 10),
                          child: Row(
                            children: [
                              Center(
                                  child: Text(
                                "Don't Have an Account?",
                                style: TextStyle(fontSize: 16),
                              )),
                              SizedBox(
                                width: 5,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              Screen_Register()));
                                },
                                child: Text(
                                  "Sign Up",
                                  style: TextStyle(
                                      color: Colors.blue, fontSize: 16),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
