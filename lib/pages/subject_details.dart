
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_flutter_project/componenets/my_messenger.dart';
import 'package:my_flutter_project/componenets/confirm_attendance.dart';
import 'package:my_flutter_project/models/subject_model.dart';
import 'package:my_flutter_project/pages/owner_subject_settings_page.dart';

import '../componenets/my_switch.dart';

class SubjectDetails extends StatefulWidget {
  SubjectDetails({super.key,});

  @override
  State<SubjectDetails> createState() => _SubjectDetailsState();
}

class _SubjectDetailsState extends State<SubjectDetails>{


  Future<DocumentSnapshot<Map<String, dynamic>>> getSubjectDetails(String docID)async{
    return await FirebaseFirestore.instance
        .collection('Subjects')
        .doc(docID).get();
  }

  bool check = false;
  User? currentUser=FirebaseAuth.instance.currentUser;
  late Future<DocumentSnapshot<Map<String, dynamic>>>subject;
  late SubjectModel args;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();

    args = ModalRoute.of(context)!.settings.arguments as SubjectModel;
    subject= getSubjectDetails(args.subjectID); // Initialize the Future
  }


  Future<List<DocumentSnapshot>> enrollmentAndSubjectData() async {

    final enrollment = await FirebaseFirestore.instance.collection('Enrollments')
        .where('subjectId',isEqualTo:args.subjectID.toString())
        .where('studentId',isEqualTo:currentUser!.email.toString()).get();

    //BECAUSE enrollment IS "LIST" TURN IT TO JUST ONE DOCUMENT
    DocumentSnapshot enrollmentDoc = enrollment.docs.first;

    final subject = await getSubjectDetails(args.subjectID);

    return [enrollmentDoc, subject];
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
            future: subject,
            builder: (BuildContext context, AsyncSnapshot snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Text('Loading...');
              } else if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              } else if (snapshot.hasData) {
                return Text('${snapshot.data['name']}');
              } else {
                return Text('No data');
              }
            },
          ),
          backgroundColor: Colors.transparent,
          foregroundColor: Theme.of(context).colorScheme.inversePrimary,
          elevation: 0,
        ),

      body:
      //CHECK IF THE currentUser is owner
      FutureBuilder(
          future: subject, builder: (BuildContext context, AsyncSnapshot snapshot){
            if(currentUser!.email!=snapshot.data['owner']){


    return FutureBuilder(
    future: enrollmentAndSubjectData(),
    builder: (BuildContext context, AsyncSnapshot snapshot){

              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              } else if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              } else if (snapshot.hasData) {
                if(snapshot.data[1]['attendance_check']==false||snapshot.data[0]['did_check_attendance']==true){
                  return Column(
                    children: [
                      Center(
                        child: Text('Owner: ${snapshot.data[1]['owner']}'),
                      ),
                      Expanded(child: MyMessenger(groupChat_id: snapshot.data[1]['group_chat_id'],)),
                    ],
                  );
                }else return ConfirmAttendance(subjectID: args.subjectID.toString());
              } else {
                return Text('No data');
              }
    }
    );
          }else{
              return
                  //SWITCHES BETWEEN 2 VIEWS
                  MySwitch(view1: Expanded(child: MyMessenger(groupChat_id: snapshot.data['group_chat_id'])), view2: OwnerSubjectSettingPage(subjectID: args.subjectID));

            }
    }
    )
    );
  }
}
