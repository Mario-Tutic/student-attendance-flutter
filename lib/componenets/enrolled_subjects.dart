import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../models/subject_model.dart';

class EnrolledSubjects extends StatefulWidget {
  const EnrolledSubjects({super.key});

  @override
  State<EnrolledSubjects> createState() => _EnrolledSubjectsState();
}

class _EnrolledSubjectsState extends State<EnrolledSubjects> {
  User? user =FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder (
        stream: FirebaseFirestore.instance.collection('Enrollments').where('studentId' ,isEqualTo:user!.email.toString()).snapshots(),
        builder: (context,snapshotStream){
          //NOW I HAVE ALL ENROLLMENTS OF THIS USER WHICH CONTAINS UID OF SUBJECTS

          //I NEED TO ITERATE THROUGH ALL THOSE UIDS AND GET SUBJECTS AND PRINT THEM

          if(snapshotStream.connectionState==ConnectionState.waiting){
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          if(snapshotStream.hasData){
            return ListView.builder(
                itemCount: snapshotStream.data!.docs.length,
                itemBuilder: (context,index){
                  return FutureBuilder(
                      future: FirebaseFirestore.instance.collection('Subjects').doc(snapshotStream.data!.docs[index]['subjectId']).get(),
                      builder: (context,snapshot){
                        if(snapshot.hasData){
                          return ListTile(
                            onTap: ()
                            {
                              Navigator.pushNamed(context,'/subject_details',arguments: SubjectModel(snapshot.data!.id.toString()));
                            },
                            title: Text(snapshot.data!['name']),
                            subtitle: Text(snapshot.data!['university']),
                          );
                        }
                        else return(
                            Text('No data!')
                        );
                      });

                });
          }
          else{
            return Center(
              child: Text('ERROR!'),
            );
          }


        });
  }
}
