import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:temp/Login-Register/Screen_login.dart';
import 'package:temp/utils.dart';

class ScreenExplore extends StatefulWidget {
  const ScreenExplore({super.key});

  @override
  State<ScreenExplore> createState() => _ScreenExploreState();
}

class _ScreenExploreState extends State<ScreenExplore> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(

          children: [
              Container(
               // color: Colors.red,
                margin: EdgeInsets.only(left: 24.94,top: 45.28),
                child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      child: Image.asset("assets/avatar.png"),
                    ),
                    SizedBox(height: 12.44,),
                    Text("Name",style: TextStyle(fontSize: 19),)
                  ],
                ),
              ),

              SizedBox(height: 48),

             Container(

               margin: EdgeInsets.only(left: 31),
               child: Column(
                 children: [
                   for(int i = 0 ; i<9 ;i++)
                     Container(
                       margin: EdgeInsets.only(bottom: 33),
                       child:Row(
                         children: [
                           Icon(Icons.person,size: 23,),
                           SizedBox(width: 14,),
                           Text("Profile",style: TextStyle(fontSize: 16),)

                         ],
                       ),
                     ),

                   InkWell(
                     onTap: (){
                       Utils a= Utils();
                       a.LogOut();
                       Navigator.push(context, MaterialPageRoute(builder: (context)=>Screen_login()));

                     },
                     child: Container(

                       child: Row(
                         children: [
                           Icon(Icons.login,size: 23,),
                           SizedBox(width: 14,),
                           Text("Sign Out",style: TextStyle(fontSize: 16),),
                         ],
                       ),
                     ),
                   ),
                   SizedBox(height: 108,),


                 ],
               ),
             ),
            Align(
              alignment: Alignment.topLeft,
              child: Container(

                margin: EdgeInsets.only(bottom: 35,left: 26),
                padding: EdgeInsets.only(left: 17,top: 13,bottom: 13),
                height: 46,
                width: 150,
                decoration: BoxDecoration(
                    color: Color(0x3300F8FF),

                ),
                child: Row(
                  children: [

                    Image.asset("assets/crown.png",height: 20,width: 20,)
                    ,SizedBox(width: 11,),
                    Text("Upgrade Pro",style: TextStyle(fontWeight: FontWeight.bold,color:Color(0xFF00F8FF) ),)
                  ],
                ),
              ),
            )




          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        shape:RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))
        ),
        actions: [

        ],



      ),
    );
  }
}
