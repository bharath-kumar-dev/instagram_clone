import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/bottomnav/bottomnav.dart';
import 'package:instagram_clone/screens/signUp/signup_screen.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

// ignore: must_be_immutable, camel_case_types
class Login_screen extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Login_screen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Uihelper.CustomImage(imgurl: 'Logo.png'),
            SizedBox(height: 20),
            Uihelper.CustomtextField(
              controller: emailController,
              text: 'Email',
              tohide: false,
              textinputtype: TextInputType.emailAddress,
            ),
            SizedBox(height: 15),
            Uihelper.CustomtextField(
              controller: passwordController,
              text: 'password',
              tohide: true,
              textinputtype: TextInputType.text,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: MediaQuery.of(context).size.width*0.50),
                Padding(
                  padding: EdgeInsets.only(right: 20),
                  child: 


                  Uihelper.CustomTextButtom(
                    text: 'Forgot password',
                    callback: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Uihelper.CustomButton(callback: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>BottomNavScreen()));
            }, buttonname: 'Log In'),
            SizedBox(height: 20),
            Row(
             mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // SizedBox(width: 150,),
                Uihelper.CustomImage(imgurl: 'Icon.png'),
                Uihelper.CustomTextButtom(
                  text: 'Log in with Facebook',
                  callback: () {},
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "OR",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Don'
                  't have an account?',
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
                Uihelper.CustomTextButtom(
                  text: 'Sign Up',
                  callback: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return SignupScreen();
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
