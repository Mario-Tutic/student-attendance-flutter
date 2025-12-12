import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../helper/helper_functions.dart';

class OwnerSubjectSettingPage extends StatefulWidget {
  const OwnerSubjectSettingPage({super.key,required this.subjectID});

  final String subjectID;
  @override
  State<OwnerSubjectSettingPage> createState() => _OwnerSubjectSettingPageState();
}

class _OwnerSubjectSettingPageState extends State<OwnerSubjectSettingPage> {

  void onOffAttendanceCheck() async{
    final subjectDocRef=await FirebaseFirestore.instance.collection('Subjects').doc(widget.subjectID);
    final subject=await subjectDocRef.get();

    if(subject.data()!['attendance_check']==true){
      subjectDocRef.update({
        'attendance_check':false,
      });
    }
    else {
      subjectDocRef.update({
        'attendance_check':true,
      });
    }



  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
            stream: FirebaseFirestore.instance.collection('Subjects').doc(widget.subjectID.toString()).snapshots(),
            builder: (context,snapshot){
              if(snapshot.hasData){
                return Expanded(
                  child: Column(
                    children: [
                      const SizedBox(height: 25,),
                      IconButton(
                        onPressed: (){onOffAttendanceCheck();},
                        icon: snapshot.data!['attendance_check']?
                        Icon(
                          Icons.offline_bolt_outlined,
                          color: Colors.green,
                        ):
                        Icon(Icons.offline_bolt_outlined),
                        iconSize:70,),

                      StreamBuilder(
                          stream: FirebaseFirestore.instance
                              .collection('Enrollments').where('subjectId', isEqualTo: widget.subjectID)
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
                              final enrollments= snapshot.data!.docs;
                              //list of users
                              return Expanded(
                                child: ListView.builder(
                                    itemCount: enrollments.length,
                                    itemBuilder: (context,index){
                                      //get individual enrollment
                                      final enrollment=enrollments[index];
                                      //get evey user for individual enrollment
                                      return FutureBuilder(
                                          future: FirebaseFirestore.instance
                                              .collection('Users')
                                              .doc(enrollment['studentId'])
                                              .get(),
                                          builder: (context,userSnapshot){
                                            if(snapshot.hasData){
                                              return ListTile(
                                                title: Text(userSnapshot.data!.data()!['username']),
                                                subtitle: Text(enrollment['studentId']),
                                                trailing: Text(enrollment['attendance_count'].toString(),),
                                              );
                                            }else {
                                              return ListTile(
                                                title: Text('No data'),
                                              );
                                            }

                                          });
                                    }
                                ),
                              );
                            }
                            else{
                              return Text('No Data!');
                            }
                          }
                      ),
                    ],
                  ),
                );
              }else{
                return Center(
                  child: Text('No data!'),
                );
              }

            });
  }
}



/*SizedBox(height: 25,),
IconButton(
onPressed: (){},
icon: Icon(Icons.offline_bolt_outlined),
iconSize:70,
),*/
