import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_flutter_project/componenets/my_textfield.dart';
import 'package:my_flutter_project/helper/helper_functions.dart';

import '../componenets/my_button.dart';

class SubjectCreationPage extends StatefulWidget {
  const SubjectCreationPage({super.key});

  @override
  State<SubjectCreationPage> createState() => _SubjectCreationPageState();
}


class _SubjectCreationPageState extends State<SubjectCreationPage> {

  TextEditingController subjectNameController=TextEditingController();
  TextEditingController universityNameController=TextEditingController();

  User? currentUser=FirebaseAuth.instance.currentUser;

  void createSubject() async{
    if(subjectNameController.text.isEmpty||universityNameController.text.isEmpty){
      displayMessageToUser('Fill all the fields!', context);
    }else{
      //try creating subject
      try{
        //create new subject document and add it to firestore
        await createSubjectDocument(currentUser);

      }on FirebaseAuthException catch(e){
        //display error message to user
        displayMessageToUser(e.code,context );
      }
      //NOTIFY USER ABOUT NEW CREATION
      displayMessageToUser('You successfully created new subject!', context);

      //EMPTY TEXT FIELDS
      subjectNameController.text='';
      universityNameController.text='';

    }
  }

  Future<void> createSubjectDocument(User? currentUser)async{

    //CREATION OF DOCUMENT INSIDE GroupChat
    final groupChatDocRef = await FirebaseFirestore.instance
        .collection('GroupChat')
        .add({});

    //CREATION OF Messages SUBCOLLECTION INSIDE NEWLY CREATED DOCUMENT
    await groupChatDocRef.collection('Messages').add({});

    //CREATE NEW SUBJECT
    await FirebaseFirestore.instance
        .collection('Subjects')
        .add({
      'name':subjectNameController.text,
      'university':universityNameController.text,
      'owner':currentUser!.email,
      'group_chat_id':groupChatDocRef.id,
      'attendance_check':false,
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Icon(
                  Icons.create,
                  size: 80,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
                SizedBox(height: 25),

                //PAGE DESCRIPTION
                Text(
                  'C R E A T E\nN E W  S U B J E C T',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                    textAlign:TextAlign.center,
                ),
                SizedBox(height: 50),

                //name of subject
                MyTextField(
                    hintText: 'Subject name',
                    obscureText: false,
                    controller: subjectNameController,
                ),
                SizedBox(height: 10),

                 //university name
                MyTextField(
                  hintText: 'University name',
                  obscureText: false,
                  controller: universityNameController,
                ),

                SizedBox(height: 25,),

                MyButton(text: 'Create', onTap: (){createSubject();}),

              ],
            ),
          ),
        ),

      )
    );
  }
}
