import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  //logout user function
  void logout(){
    FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              //drawer header
              DrawerHeader(
                  child: Icon(
                    Icons.favorite,
                    color: Theme.of(context).colorScheme.inversePrimary,

                  ),
              ),

              //home
              ListTile(
                leading: Icon(Icons.home),
                title:Text("H O M E"),
                onTap: (){
                  //this is already home so just pop drawer
                  //though im a bit confused
                  Navigator.pop(context);
                },
              ),

              //profile
              ListTile(
                leading: Icon(Icons.person),
                title:Text("P R O F I L E"),
                onTap: (){
                  //pop drawer
                  Navigator.pop(context);
                  //navigate to profile page
                  Navigator.pushNamed(context, '/profile_page');
                },
              ),

              //users
              ListTile(
                leading: Icon(Icons.group),
                title:Text("U S E R S"),
                onTap: (){
                  //pop drawer
                  Navigator.pop(context);
                  //navigate to profile page
                  Navigator.pushNamed(context, '/users_page');
                },
              ),

              //subject creation
              ListTile(
                leading: Icon(Icons.create),
                title:Text("N E W  S U B J E C T"),
                onTap: (){
                  //pop drawer
                  Navigator.pop(context);
                  //navigate to profile page
                  Navigator.pushNamed(context, '/subject_creation_page');
                },
              ),
            ],
          ),
          //logout
          Padding(
            padding: const EdgeInsets.only(bottom: 25),
            child: ListTile(
              leading: Icon(Icons.home),
              title:Text("L O G O U T"),
              onTap: (){
                Navigator.pop(context);

                //logout
                logout();
              },
            ),
          )
        ],
      ),
    );
  }
}
