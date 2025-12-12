import 'package:flutter/material.dart';
import 'package:my_flutter_project/componenets/my_button.dart';
import 'package:my_flutter_project/componenets/my_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_flutter_project/helper/helper_functions.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key, required this.onTap});
  final void Function()? onTap;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  //text controllers
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  //login method will implement later when i connect to firebase
  Future<void> login() async {
    showDialog(
        context: context,
        builder: (context)=>const Center(
          child: CircularProgressIndicator(),
        ),
    );
    //try to sign in
    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text
      );
      //if all is alright pop loading circle
      if(context.mounted) Navigator.pop(context);
    }
    //display any errors
    on FirebaseAuthException catch(e){
      //pop loading circle
      Navigator.pop(context);
      displayMessageToUser(e.code, context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

            //logo
              Icon(
                Icons.person,
                size: 80,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            SizedBox(height: 25),

            //app name
              Text(
                'A T T E N D A N C E',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 50),

            //email textfield
              MyTextField(
                  hintText: "Email",
                  obscureText: false,
                  controller: emailController
              ),
              SizedBox(height: 10),

            //password textfield
              MyTextField(
                  hintText: "Password",
                  obscureText: true,
                  controller: passwordController
              ),
              SizedBox(height: 10),

            //forgot password button
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                  children:[
                    Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    )
                  ]
              ),
            SizedBox(height: 25,),

            //sign in button
              MyButton(text: 'Login', onTap: login),
              SizedBox(height: 25,),

            //dont have an account ? Register here
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children:[
                  Text(
                    "Don't have an account?",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary
                    )
                  ),
                  GestureDetector(
                    onTap: widget.onTap,
                    child: Text(
                      "Register Here",
                      style: TextStyle(
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),

                ]
              )

            ],
          ),
        ),
      ),
    );
  }
}
