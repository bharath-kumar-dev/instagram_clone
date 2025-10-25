import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instagram_clone/screens/login/login_screen.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

class SignupScreen extends StatelessWidget {
  TextEditingController emaiController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController usernameController = TextEditingController();

 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Uihelper.CustomImage(imgurl: 'Instagram Logo.png'),
            SizedBox(height: 30),
            Uihelper.CustomtextField(
              controller: emaiController,
              text: 'Email',
              tohide: false,
              textinputtype: TextInputType.emailAddress,
            ),
              SizedBox(height: 10,),
            Uihelper.CustomtextField(
              controller: passwordController,
              text: 'Password',
              tohide: true,
              textinputtype: TextInputType.text,
            ),
            SizedBox(height: 10,),
            Uihelper.CustomtextField(
              controller: usernameController,
              text: 'Username',
              tohide: false,
              textinputtype: TextInputType.name,
            ),
            SizedBox(height: 30,),
            Uihelper.CustomButton(callback: (){}, buttonname: 'Sign Up'),
             SizedBox(height: 20,),
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account?',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),),
                Uihelper.CustomTextButtom(text: 'Sign In', callback: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
                    return Login_screen();
                  }));
                })
              ],
             )
          ],
        ),
      ),
    );
  }
}
