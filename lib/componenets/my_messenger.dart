import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../database/firestore.dart';
import 'my_post_button.dart';
import 'my_textfield.dart';

class MyMessenger extends StatefulWidget {
  const MyMessenger({super.key,required this.groupChat_id});
  final String groupChat_id;

  @override
  State<MyMessenger> createState() => _MyMessengerState();
}

class _MyMessengerState extends State<MyMessenger> {

  //logged in user
  User? currentUser=FirebaseAuth.instance.currentUser;

  late final FirestoreDatabase database;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    database = FirestoreDatabase.named(widget.groupChat_id);
  }
  //firestore access


  //text controller
  final TextEditingController newPostController = TextEditingController();

  //post message
  void postMessage(){
    //only post message if there is something in the text field
    if(newPostController.text.isNotEmpty){
      database.addPost(newPostController.text);

      //clear the controller
      newPostController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //textfield for users to type
        Padding(
          padding: const EdgeInsets.all(25),
          child: Row(
            children: [
              //textfield

              Expanded(
                child: MyTextField(
                    hintText: 'Say something..',
                    obscureText: false,
                    controller: newPostController
                ),
              ),

              //post button
              PostButton(onTap: postMessage),
            ],
          ),
        ),

        //posts/messages
        StreamBuilder(
          stream: database.getPostsStream(),
          builder: (context,snapshot){
            //show loading circle
            if(snapshot.connectionState==ConnectionState.waiting){
              return Center(
                child: CircularProgressIndicator(),
              );
            }

            //get all posts
            final posts = snapshot.data!.docs;

            //no data?
            if(snapshot.hasData==null || posts.isEmpty){
              return const Center(
                child: Text('No messages yet.. '),
              );
            }

            //return a list
            return Expanded(
              child:ListView.builder(
                //this approach with length is bad but for now
                //is good. You should use paggination
                  itemCount: posts.length,
                  itemBuilder: (context,index){
                    //get each individual post
                    final post = posts[index];

                    //extract data form each post
                    String message=post['PostMessage'];
                    String userEmail = post['UserEmail'];
                    Timestamp timestamp= post['TimeStamp'];

                    //return as a list tile
                    return ListTile(
                      title: Text(message),
                      subtitle: Text(
                        userEmail,
                        style:TextStyle(
                            color: userEmail==currentUser!.email? Colors.red:Theme.of(context).colorScheme.secondary

                        ),
                      ),
                    );

                    //return it as list tile
                  }),
            );

          },
        )

      ],
    );
  }
}
