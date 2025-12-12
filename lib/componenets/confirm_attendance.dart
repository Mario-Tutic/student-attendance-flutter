
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ConfirmAttendance extends StatefulWidget {
  String subjectID;

  ConfirmAttendance({super.key,required this.subjectID});

  @override
  State<ConfirmAttendance> createState() => _ConfirmAttendanceState();
}

class _ConfirmAttendanceState extends State<ConfirmAttendance> {

  User? currentUser=FirebaseAuth.instance.currentUser;

  //future to fetch user details
  Future<DocumentSnapshot<Map<String,dynamic>>> getUserDetails()async{
    return await FirebaseFirestore.instance
        .collection('Users')
        .doc(currentUser!.email)
        .get();
  }

  //INCREMENT attendance_count AND SWITCH did_check_attendance
  //BOTH OF THIS VALUES ARE INSIDE Enrollments
  //TO GET RIGHT Enrollments document i need subject uid
  Future<void> confirmAttendance() async{
    print('----------------------------------------------------------------------   ${widget.subjectID}');
    final userDetails = await getUserDetails();
    
    final enrollment = await FirebaseFirestore.instance.collection('Enrollments')
        .where('subjectId',isEqualTo:widget.subjectID.toString())
        .where('studentId',isEqualTo:currentUser!.email.toString()).get();

    if(enrollment.docs.isNotEmpty){
      DocumentSnapshot firstDocument = enrollment.docs.first;
      final enrollmentDocRef= FirebaseFirestore.instance.collection('Enrollments').doc(firstDocument.id.toString());

      //UPDATE attendance_counter AND SWITCH check_attendance field
      await enrollmentDocRef.update({
        'did_check_attendance':true,
        'attendance_count':firstDocument['attendance_count']+1,
      });
    }else{
      print('---------------------------------------------ITS EMPTY');
    }

  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      //SHOW BIG ICON BUTTON IN MIDDLE, WIHICH WHEN PRESSED INCIREASES ATTENDANCE
      children: [
        Text(
          'Confirm your Attendance:',
          style: TextStyle(
            fontSize: 18,
          ),
        ),
        SizedBox(height: 80),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: IconButton(
                  onPressed: (){confirmAttendance();},
                  iconSize:80,
                  icon: Icon(
                    Icons.check,
                    color: Colors.green,
                  )),
            ),
          ],),

      ],
      //COUNTER IN SPECIFIC ENROLLMENT AND TURN CONTROL VARIABLE BACK

    );
  }
}
