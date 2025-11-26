import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'package:temp/utils.dart';

import 'Screen_login.dart';
import 'Screen_verifi.dart';

class Screen_Register extends StatefulWidget {
  const Screen_Register({super.key});

  @override
  State<Screen_Register> createState() => _Screen_RegisterState();
}

class _Screen_RegisterState extends State<Screen_Register> {
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  TextEditingController fullname = TextEditingController();
  TextEditingController repass = TextEditingController();
  bool showpass = true;
  bool showrepass = true;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    email.dispose();
    pass.dispose();
    fullname.dispose();
    repass.dispose();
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
        appBar: AppBar(),
        body: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          margin:
                              EdgeInsets.only(left: 29, top: 30, bottom: 20),
                          child: Text(
                            "Sign up",
                            style: TextStyle(fontSize: 24),
                          )),

                      Container(
                        height: height * 56 / 812,
                        width: width * 317 / 375,
                        margin:
                            EdgeInsets.only(left: 28, right: 30, bottom: 20),
                        child: TextField(
                          controller: fullname,
                          decoration: InputDecoration(
                            hintText: "Your Name",
                            hintStyle: TextStyle(
                                fontSize: 14, color: Color(0xFF747688)),
                            contentPadding:
                                EdgeInsets.only(left: 15, top: 17, bottom: 17),
                            prefixIcon: Icon(
                              Icons.person_3_outlined,
                              color: Color(0xFF747688),
                            ),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0),
                                borderSide:
                                    BorderSide(color: Color(0xFF747688))),
                          ),
                        ),
                      ),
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
                            contentPadding:
                                EdgeInsets.only(left: 15, top: 17, bottom: 17),
                            prefixIcon: Icon(
                              Icons.mail_outline,
                              color: Color(0xFF747688),
                            ),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0),
                                borderSide:
                                    BorderSide(color: Color(0xFF747688))),
                          ),
                        ),
                      ),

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
                      // Container(
                      //   height: 56,
                      //   width: 317,
                      //   margin: EdgeInsets.only(left: 28,right: 30,bottom: 20),
                      //
                      //   decoration: BoxDecoration(
                      //       border: Border.all(color: Colors.black38),
                      //       borderRadius: BorderRadius.circular(10.0)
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
                      //           Icons.lock_outline,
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
                      //           obscureText: showpass,
                      //           controller: pass,
                      //           style: TextStyle(
                      //             fontSize: 14,
                      //             color:Colors.black,
                      //           ),
                      //
                      //           decoration: InputDecoration(
                      //               hintText: "Password",
                      //
                      //             hintStyle: const TextStyle(fontSize: 12,color: Color(0xFF747688)),
                      //             border: InputBorder.none,
                      //           ),
                      //
                      //
                      //         ),
                      //       ),
                      //       InkWell(
                      //         onTap: (){
                      //           setState(() {
                      //             showpass=!showpass;
                      //           });
                      //         },
                      //         child: Container(
                      //           margin:  EdgeInsets.only(top: 16,bottom: 16,right: 4),
                      //           decoration: BoxDecoration(
                      //             borderRadius: BorderRadius.circular(10),
                      //           ),
                      //           child:  Icon(showpass ? Icons.visibility : Icons.visibility_off,
                      //             size: 24,
                      //             color: Colors.grey,
                      //           ),
                      //         ),
                      //       )
                      //     ],
                      //   ),
                      // ),
                      Container(
                        height: height * 56 / 812,
                        width: width * 317 / 375,
                        margin:
                            EdgeInsets.only(left: 28, right: 30, bottom: 20),
                        child: TextField(
                          controller: pass,
                          obscureText: showpass,
                          keyboardType: TextInputType.visiblePassword,
                          decoration: InputDecoration(
                            hintText: "Password",
                            hintStyle: TextStyle(
                                fontSize: 14, color: Color(0xFF747688)),
                            contentPadding:
                                EdgeInsets.only(left: 15, top: 17, bottom: 17),
                            prefixIcon: Icon(
                              Icons.lock_outline,
                              color: Color(0xFF747688),
                            ),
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
                                      )),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0),
                                borderSide:
                                    BorderSide(color: Color(0xFF747688))),
                          ),
                        ),
                      ),
                      // Container(
                      //   height: 56,
                      //   width: 317,
                      //   margin: EdgeInsets.only(left: 28,right: 30,bottom: 20),
                      //
                      //   decoration: BoxDecoration(
                      //       border: Border.all(color: Colors.black38),
                      //       borderRadius: BorderRadius.circular(10.0)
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
                      //           Icons.lock_outline,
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
                      //           obscureText: showrepass,
                      //           controller: repass,
                      //           style: TextStyle(
                      //             fontSize: 14,
                      //             color: Colors.black,
                      //           ),
                      //
                      //           decoration: InputDecoration(
                      //               hintText: "Re Password",
                      //
                      //             hintStyle: const TextStyle(fontSize: 12,color: Color(0xFF747688)),
                      //             border: InputBorder.none,
                      //           ),
                      //
                      //
                      //         ),
                      //       ),
                      //       InkWell(
                      //         onTap: (){
                      //           setState(() {
                      //             showrepass=!showrepass;
                      //           });
                      //         },
                      //         child: Container(
                      //           margin:  EdgeInsets.only(top: 16,bottom: 16,right: 4),
                      //           decoration: BoxDecoration(
                      //             borderRadius: BorderRadius.circular(10),
                      //           ),
                      //           child:  Icon(showrepass ? Icons.visibility : Icons.visibility_off,
                      //             size: 24,
                      //             color: Colors.grey,
                      //           ),
                      //         ),
                      //       )
                      //     ],
                      //   ),
                      // ),
                      Container(
                        height: height * 56 / 812,
                        width: width * 317 / 375,
                        margin:
                            EdgeInsets.only(left: 28, right: 30, bottom: 20),
                        child: TextField(
                          controller: repass,
                          keyboardType: TextInputType.visiblePassword,
                          obscureText: showrepass,
                          decoration: InputDecoration(
                            hintText: "Re Password",
                            hintStyle: TextStyle(
                                fontSize: 14, color: Color(0xFF747688)),
                            contentPadding:
                                EdgeInsets.only(left: 15, top: 17, bottom: 17),
                            prefixIcon: Icon(
                              Icons.lock_outline,
                              color: Color(0xFF747688),
                            ),
                            suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    showrepass = !showrepass;
                                  });
                                },
                                icon: showrepass
                                    ? Icon(Icons.visibility,
                                        color: Color(0xFF747688))
                                    : Icon(
                                        Icons.visibility_off,
                                        color: Color(0xFF747688),
                                      )),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0),
                                borderSide:
                                    BorderSide(color: Color(0xFF747688))),
                          ),
                        ),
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

                      SizedBox(
                        height: 18,
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 52, right: 52),
                        height: height * 58 / 812,
                        width: width * 271 / 375,
                        decoration: BoxDecoration(
                            color: (email.text.isNotEmpty &&
                                    pass.text.isNotEmpty &&
                                    pass.text == repass.text &&
                                    fullname.text.isNotEmpty)
                                ? Color(0xFF5669FF)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(10)),
                        child: InkWell(
                          onTap: email.text.isEmpty &&
                                  pass.text.isEmpty &&
                                  pass.text == repass.text &&
                                  fullname.text.isEmpty
                              ? null
                              : () async {
                                  bool success = false;


                                 success = await  context.read<Utils>().writeFirebase(
                                      email: email.text,
                                      password: pass.text,
                                      name: fullname.text);

                                  print(success);

                                  if (success == true) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => ScreenVerifi(
                                                  email: email.text,
                                                )));
                                  } else {
                                    SnackBar a = SnackBar(content: Text("808"));
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(a);
                                  }
                                },
                          child: Row(
                            children: [
                              Container(
                                  margin: EdgeInsets.only(
                                      top: 18, bottom: 19, left: 102),
                                  child: Text(
                                    "SIGN UP",
                                    style: TextStyle(
                                        color: (email.text.isNotEmpty &&
                                                pass.text.isNotEmpty &&
                                                pass.text == repass.text &&
                                                fullname.text.isNotEmpty)
                                            ? Colors.white
                                            : Colors.black),
                                  )),
                              Spacer(),
                              Container(
                                  decoration: BoxDecoration(
                                      color: (email.text.isNotEmpty &&
                                              pass.text.isNotEmpty &&
                                              pass.text == repass.text &&
                                              fullname.text.isNotEmpty)
                                          ? Color(0xFF3D56F0)
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(30)),
                                  margin: EdgeInsets.only(
                                      right: 14, top: 14, bottom: 14),
                                  child: Icon(
                                    Icons.arrow_forward,
                                    color: (email.text.isNotEmpty &&
                                            pass.text.isNotEmpty &&
                                            pass.text == repass.text &&
                                            fullname.text.isNotEmpty)
                                        ? Colors.white
                                        : Colors.black,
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
                        margin: EdgeInsets.only(left: 78, top: 20),
                        child: Row(
                          children: [
                            Center(
                                child: Text(
                              "Already have an account?",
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
                                        builder: (context) => Screen_login()));
                              },
                              child: Text(
                                "Sign In",
                                style:
                                    TextStyle(color: Colors.blue, fontSize: 16),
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
    ));
  }
}
