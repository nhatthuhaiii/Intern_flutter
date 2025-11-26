import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_Event.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_Explore.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_Home.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_Map.dart';
import 'package:temp/Screen/Main_Screen/Main_Screen/Screen_profile.dart';

class Screen_Main extends StatefulWidget {
  const Screen_Main({super.key, required this.currentPage});
  final NavigationPages currentPage;

  @override
  State<Screen_Main> createState() => _Screen_MainState();
}

class _Screen_MainState extends State<Screen_Main> {
  int _currentNavigationIndex = 0;
  late List<Widget> _pages;
  final double _fontSize = 9;
  Color colorItem = Colors.blue;
  final double _iconSize = 23;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _currentNavigationIndex = widget.currentPage.index;
    _pages = [
      ScreenExplore(),
      ScreenEvent(),
      ScreenMap(),
      ScreenProfile(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: buidbody(),
      //  drawer: Drawer(),
      floatingActionButton: _currentNavigationIndex == 0
          ? FloatingActionButton(
              shape: CircleBorder(),
              onPressed: () {
                _changePages(2);
              },
              backgroundColor: colorItem,
              child: Icon(Icons.add, color: Colors.white),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar:
          _currentNavigationIndex == 0 ? buidBottomBar() : null,
    ));
  }

  Widget buidbody() {
    return Stack(
      children: [
        Container(
            padding: const EdgeInsets.only(top: 0, bottom: 0),
            child: _pages[_currentNavigationIndex]),
      ],
    );
  }

  BottomNavigationBar buidBottomBar() {
    return BottomNavigationBar(
      iconSize: _iconSize,
      currentIndex: _currentNavigationIndex,
      selectedLabelStyle: TextStyle(
        fontSize: _fontSize,
      ),
      unselectedLabelStyle: TextStyle(fontSize: _fontSize, color: Colors.grey),
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(
            icon: Icon(Icons.explore,
                color: _currentNavigationIndex == 0
                    ? Colors.blue
                    : Colors.black45),
            label: "Explore"),

        BottomNavigationBarItem(
            icon: Icon(
              Icons.event_note_outlined,
              color:
                  _currentNavigationIndex == 1 ? Colors.blue : Colors.black45,
            ),
            label: "Event"),
        // BottomNavigationBarItem(icon: Icon(Icons.home,color: Colors.black45),label: "Home"),
        BottomNavigationBarItem(
            icon: Icon(Icons.location_on,
                color: _currentNavigationIndex == 2
                    ? Colors.blue
                    : Colors.black45),
            label: "Map"),
        BottomNavigationBarItem(
            icon: Icon(Icons.person,
                color: _currentNavigationIndex == 3
                    ? Colors.blue
                    : Colors.black45),
            label: "Profile"),
      ],
      onTap: onTapNavigationBar,
    );
  }

  void onTapNavigationBar(int value) {
    switch (NavigationPages.values[value]) {
      case NavigationPages.explore:
        _changePages(value);
        break;
      case NavigationPages.events:
        _changePages(value);
        break;
      // case NavigationPages.home:
      //   _changePages(value);
      //   break;
      case NavigationPages.map:
        _changePages(value);
        break;
      case NavigationPages.profile:
        _changePages(value);
        break;
    }
  }

  void _changePages(int value) {
    setState(() {
      _currentNavigationIndex = value;
    });
  }
}

enum NavigationPages {
  explore,
  events,
  // home,
  map,

  profile,
}
