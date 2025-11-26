import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_Explore.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_main.dart';

class ScreenMap extends StatefulWidget {
  const ScreenMap({super.key});

  @override
  State<ScreenMap> createState() => _ScreenMapState();
}

class _ScreenMapState extends State<ScreenMap> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Stack(children: [
            FlutterMap(
              options: MapOptions(
                  initialCenter: LatLng(16.4637, 107.5848), initialZoom: 16),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                MarkerLayer(markers: [
                  Marker(
                      point: LatLng(16.4625, 107.5857),
                      child: Container(
                          height: 40,
                          width: 40,
                          color: Colors.orange,
                          child: Icon(
                            Icons.sports_basketball,
                            size: 30,
                            color: Colors.white,
                          ))),
                  Marker(
                      point: LatLng(16.4684, 107.5855),
                      child: Container(
                          height: 40,
                          width: 40,
                          color: Colors.blue,
                          child: Icon(
                            Icons.music_note,
                            size: 30,
                            color: Colors.white,
                          ))),
                  Marker(
                      point: LatLng(16.4694, 107.5755),
                      child: Container(
                          height: 40,
                          width: 40,
                          color: Colors.green,
                          child: Icon(
                            Icons.restaurant_menu_sharp,
                            size: 30,
                            color: Colors.white,
                          )))
                ])
              ],
            ),
            Column(
              children: [
                Column(
                  children: [
                    Row(
                      children: [
                        InkWell(
                          child: Container(
                            margin: EdgeInsets.only(left: 25, top: 25),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.black12)),
                            height: 51,
                            width: 262,
                            child: InkWell(
                              onTap: () {
                                showSearch(
                                    context: context,
                                    delegate: searchLocation());
                              },
                              child: Container(
                                height: 18,
                                width: 208.66,
                                child: Row(
                                  children: [
                                    IconButton(
                                      icon: Icon(Icons.arrow_back,
                                          color: Colors.black),
                                      onPressed: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    Screen_Main(
                                                        currentPage:
                                                            NavigationPages
                                                                .explore)));
                                      },
                                    ),
                                    Expanded(
                                      child: TextField(
                                        decoration: InputDecoration(
                                          hintText:
                                              'Find for food or restaurant...',
                                          hintStyle:
                                              TextStyle(color: Colors.grey),
                                          border: InputBorder.none,
                                        ),
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 12,
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 25),
                          height: 51,
                          width: 49,
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.black12),
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10)),
                          child: Icon(
                            Icons.my_location,
                            size: 22,
                            color: Colors.blue,
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25),
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          for (int i = 0; i < 5; i++)
                            Container(
                                margin: EdgeInsets.only(right: 10.34),
                                height: 40,
                                width: 106.06,
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.black12),
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 13,
                                    ),
                                    Icon(
                                      Icons.sports_basketball,
                                      size: 19.64,
                                      color: Colors.orange,
                                    ),
                                    SizedBox(
                                      width: 7,
                                    ),
                                    Text(
                                      "Sports",
                                      style: TextStyle(fontSize: 16.61),
                                    ),
                                  ],
                                ))
                        ],
                      ),
                    )
                  ],
                ),
                Spacer(),
                Container(
                  height: 106,
                  width: 327,
                  margin: EdgeInsets.only(bottom: 37),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (int i = 0; i < 4; i++)
                        Container(
                            width: 317,
                            margin: EdgeInsets.only(right: 13),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.black38)),
                            child: Text("a")),
                    ],
                  ),
                )
              ],
            )
          ]),
        ),
      ),
    );
  }
}

class searchLocation extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    // TODO: implement buildActions
    throw UnimplementedError();
  }

  @override
  Widget? buildLeading(BuildContext context) {
    // TODO: implement buildLeading
    throw UnimplementedError();
  }

  @override
  Widget buildResults(BuildContext context) {
    // TODO: implement buildResults
    throw UnimplementedError();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // TODO: implement buildSuggestions
    throw UnimplementedError();
  }
}
