import 'dart:async';

import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/login/login_screen.dart';

import 'package:instagram_clone/widgets/uihelper.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){return Login_screen();}));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Uihelper.CustomImage(imgurl: 'image 1.png'),
            SizedBox(height: 10,),
            Uihelper.CustomImage(imgurl: 'Logo.png'),
          ],
        ),
      ),
    );
  }
}
