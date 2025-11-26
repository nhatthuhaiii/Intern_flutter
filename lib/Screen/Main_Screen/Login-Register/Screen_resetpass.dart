import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:temp/utils.dart';

class ScreenResetpass extends StatefulWidget {
  const ScreenResetpass({super.key});

  @override
  State<ScreenResetpass> createState() => _ScreenResetpassState();
}

class _ScreenResetpassState extends State<ScreenResetpass> {
  TextEditingController email = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    email.dispose();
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
          height: height,
          width: width,
          margin: EdgeInsets.only(left: 28, right: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Resset Password",
                style: TextStyle(fontSize: 24),
              ),
              SizedBox(
                height: 12,
              ),
              Text(
                  "Please enter your email address to request  a password reset"),
              SizedBox(
                height: 26,
              ),
              Container(
                height: height * 56 / 812,
                width: width * 317 / 375,
                margin: EdgeInsets.only(bottom: 20),
                child: TextField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: "abc@gmail.com",
                    hintStyle:
                        TextStyle(fontSize: 14, color: Color(0xFF747688)),
                    contentPadding:
                        EdgeInsets.only(left: 15, top: 17, bottom: 17),
                    prefixIcon: Icon(
                      Icons.mail_outline,
                      color: Color(0xFF747688),
                    ),

                    // suffixIcon: IconButton(onPressed: (){
                    //
                    //   setState(() {
                    //     showrepass = !showrepass;
                    //   });
                    // }, icon:showrepass ? Icon(Icons.visibility,color: Color(0xFF747688)) : Icon(Icons.visibility_off,color: Color(0xFF747688),) )

                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: Color(0xFF747688))),
                  ),
                ),
              ),
              // Container(
              //   height: 56,
              //   width: 317,
              //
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
              //           style: const TextStyle(
              //             fontSize: 14,
              //             color: Colors.black
              //           ),
              //           decoration: const InputDecoration(
              //             hintText: "abc@email.com",
              //             hintStyle: TextStyle(fontSize: 12,color: Color(0xFF747688),),
              //             border: InputBorder.none,
              //           ),
              //           keyboardType: TextInputType.emailAddress,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              SizedBox(
                height: 40,
              ),
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  margin: EdgeInsets.only(left: 24, right: 24),
                  height: height * 58 / 812,
                  width: width * 271 / 375,
                  decoration: BoxDecoration(
                      color: Color(0xFF5669FF),
                      borderRadius: BorderRadius.circular(10)),
                  child: InkWell(
                    onTap: () async {
                      if (email.text.isEmpty) {
                        SnackBar a = SnackBar(content: Text("Emaill not null"));
                        ScaffoldMessenger.of(context).showSnackBar(a);
                        return;
                      }


                      bool sucess = false;
                      sucess = await context.read<Utils>().sendPasswordResetEmail(email!.text);
                      if (sucess) {
                        SnackBar a =
                            SnackBar(content: Text("Send Emaill succesfull"));
                        ScaffoldMessenger.of(context).showSnackBar(a);
                      } else {
                        SnackBar a =
                            SnackBar(content: Text("Not Send Emaill "));
                        ScaffoldMessenger.of(context).showSnackBar(a);
                      }
                    },
                    child: Row(
                      children: [
                        Spacer(),
                        Text(
                          "SEND",
                          style: TextStyle(color: Colors.white),
                        ),
                        Spacer(),
                        Container(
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
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
