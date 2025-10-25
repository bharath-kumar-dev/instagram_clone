import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/Heart/heartscreen.dart';
import 'package:instagram_clone/screens/home/homescreen.dart';
import 'package:instagram_clone/screens/post/main_post_screen.dart';
// import 'package:instagram_clone/screens/profile/postscreen.dart';
import 'package:instagram_clone/screens/profile/profilescreen.dart';
import 'package:instagram_clone/screens/search/searchscreen.dart';


class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int currentIndex = 0;
  List <Widget> pages =[Homescreen(), Searchscreen(), MainPostScreen(),
   Heartscreen(), Profilescreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.black,
        onTap: (index){setState(() {
              currentIndex =index;
        });
      
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.plus_app),
            label: 'Post',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.heart),
            label: 'Heart',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.profile_circled),
            label: 'Profile',
          ),
        ],
      ),
      body:  IndexedStack(children: pages, index: currentIndex,),
    );
  }
}
