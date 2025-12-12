import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_flutter_project/componenets/my_back_button.dart';
import 'package:my_flutter_project/helper/helper_functions.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('Users')
              .snapshots(),
          builder: (context,snapshot){
            //errors
            if(snapshot.hasError){
              displayMessageToUser('Something went wrong', context);
              return Text("Error: ${snapshot.error}");
            }

            //loading circle
            else if(snapshot.connectionState==ConnectionState.waiting){
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            //data received
            else if(snapshot.hasData){
              final users= snapshot.data!.docs;
              return Column(
                children: [
                  //back button
                  const Padding(
                      padding: EdgeInsets.only(
                        top: 50,
                        left: 25,
                      ),
                    child: Row(
                      children: [
                        MyBackButton(),
                      ],
                    ),
                  ),

                  //list of users
                  Expanded(
                    child: ListView.builder(
                        itemCount: users.length,
                        itemBuilder: (context,index){
                        //get individual user
                        final user=users[index];
                        return ListTile(
                          title: Text(user['username']),
                          subtitle: Text(user['email']),
                        );
                      }
                    ),
                  ),
                ]
              );
            }
            else{
              return Text('No Data!');
            }
          }
      ),
    );
  }
}
