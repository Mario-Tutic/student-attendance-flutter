import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_flutter_project/componenets/my_button.dart';
import 'package:my_flutter_project/componenets/my_textfield.dart';

import '../helper/helper_functions.dart';

class RegisterPage extends StatefulWidget {
  RegisterPage({super.key,required this.onTap});

  final void Function()? onTap;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  //text controllers
  TextEditingController usernameController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  TextEditingController confirmPasswordController = TextEditingController();

  void register() async {
    if(passwordController.text!=confirmPasswordController.text){
      //loading circle
      //in the tutorial he is showing circular progress indicator inside showDialog
      //which is unnecessary if you ask me cuz these should be instant operations
      //though except operation when we really create user using FirebaseAuth

      //show error message to user
      displayMessageToUser("Passwords don't match",context);
    }else{

      //try creating user
      try{
        //create the user
        UserCredential? userCredential= await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text
        );

        //create user document and add to firestore
        createUserDocument(userCredential);

      }on FirebaseAuthException catch(e){
        //display error message to user
        displayMessageToUser(e.code,context );
      }
    }
  }
  //create a user document and collect them in firestore
  Future<void> createUserDocument(UserCredential? userCredential) async{
    if(userCredential!= null && userCredential.user != null){
      await FirebaseFirestore.instance
          .collection("Users")
          .doc(userCredential.user!.email)
          .set({
        'email':userCredential.user!.email,
        'username':usernameController.text,
        });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: SingleChildScrollView(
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

                //username textfield
                MyTextField(
                    hintText: "Username",
                    obscureText: false,
                    controller: usernameController
                ),
                SizedBox(height: 10),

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

                //confirm password textfield
                MyTextField(
                    hintText: "Confirm Password",
                    obscureText: true,
                    controller: confirmPasswordController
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

                //register button
                MyButton(text: 'Register', onTap: register),
                SizedBox(height: 25,),

                //dont have an account ? Register here
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      Text(
                          "Already have an account?",
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary
                          )
                      ),
                      GestureDetector(
                        onTap: widget.onTap,
                        child: Text(
                          "Login Here",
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
      ),
    );
  }
}
