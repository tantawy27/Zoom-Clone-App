import 'package:flutter/material.dart';
import 'package:zoom_app/my_code/auth_code.dart';
import 'package:zoom_app/my_ui/home_ui.dart';
import 'package:zoom_app/my_ui/my_button/my_button.dart';

class LoginUI extends StatelessWidget {
  //const LoginUI({super.key});
  final AuthCode _authCode = AuthCode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        
      mainAxisAlignment:MainAxisAlignment.center,
      
        children: [ 


        Text("Enjoy Your Meetings",style: TextStyle(fontSize:25,
        fontWeight: FontWeight.bold)
         ),


         Padding(
           padding: const EdgeInsets.symmetric(vertical: 15),
           child: Image.asset('assets/images/LoginScreen.png',),
         ),



         MyButton(txt:"Sign In With Google",onClick:(){
          _authCode.SignInWithGoogle();
          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext){
            return HomeUI();
          }
          )
          
          );

         }
         ,),
                 
        

      ],
      )
    );
  }
}