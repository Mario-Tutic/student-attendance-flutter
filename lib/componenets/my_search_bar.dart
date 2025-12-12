import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../helper/helper_functions.dart';


class MySearchBar extends StatefulWidget {
  const MySearchBar({super.key});

  @override
  State<MySearchBar> createState() => _MySearchBarState();
}

class _MySearchBarState extends State<MySearchBar> {

  User? currentUser=FirebaseAuth.instance.currentUser;
  bool reload = false;

  Future<void> createEnrollmentDocument(User? currentUser,String subjectId)async{

    final snapshot = await FirebaseFirestore.instance.collection('Enrollments')
        .where('subjectId',isEqualTo: subjectId)
        .where('studentId',isEqualTo: currentUser!.email)
        .get();

    if(snapshot.docs.isEmpty){
      await FirebaseFirestore.instance
          .collection('Enrollments')
          .add({
        'subjectId':subjectId,
        'studentId':currentUser!.email,
        'did_check_attendance':false,
        'attendance_count':0,
      });
    }
    else{
      displayMessageToUser('You are already enrolled to this subject', context);
    }

  }

  // The query currently being searched for. If null, there is no pending request.
  String? _searchingWithQuery;

  // The most recent options received from the API.
  late Iterable<Widget> _lastOptions = <Widget>[];

  @override
  Widget build(BuildContext context) {

    return SearchAnchor(
      //just appearance
        isFullScreen: false,
        builder: (BuildContext context, SearchController controller) {
          return SearchBar(
            controller: controller,
            elevation: const MaterialStatePropertyAll<double>(0),
            padding: const MaterialStatePropertyAll<EdgeInsets>(
                EdgeInsets.symmetric(horizontal: 16.0)),
            onTap: () {
              controller.openView();
            },
            onChanged: (_) {
              controller.openView();
            },
            leading: const Icon(Icons.search),
          );
        },

        //EVERYTHING BELOW IS LOGIC BEHIND SUGGESTIONS SHOWN IN DROP DOWN
        suggestionsBuilder:
            (BuildContext context, SearchController controller) async {

          _searchingWithQuery = controller.text;
          //FETCH DATA FROM FIRESTORE
          QuerySnapshot querySnapshot = await FirebaseFirestore.instance.collection('Subjects').get();

          //I NEED TO USE LIST OF QueryDocumentSnapshot BECAUSE OF ID PROPERTY
          //FOR ENROLMENTS
          List<QueryDocumentSnapshot<Object?>> querySnapshotFiltered=[];

          //FILTER BY QUERY THIS MUST BE DONE ON CLIENT SIDE BECAUSE
          //FIRESTORE CANT FILTER BIT PARTIAL MATCH OF 2 WORDS
          if(_searchingWithQuery!=null&&_searchingWithQuery!.isNotEmpty){

            querySnapshotFiltered = querySnapshot.docs.where((element){
              return element['name'].toLowerCase().contains(_searchingWithQuery!.toLowerCase());
            }).toList();
          }
          else{
            querySnapshotFiltered = querySnapshot.docs;
          }


          // If another search happened after this one, throw away these options.
          // Use the previous options instead and wait for the newer request to
          // finish.
          if (_searchingWithQuery != controller.text) {
            return _lastOptions;
          }

          _lastOptions = List<ListTile>.generate(querySnapshotFiltered.length, (int index) {

            return ListTile(
              title: Text(querySnapshotFiltered[index]['name']),
              subtitle: Text(querySnapshotFiltered[index]['university']),
              leading: const Icon(Icons.add),
              onTap: (){
                yesNoDialog(
                      context,
                      (){
                        createEnrollmentDocument(currentUser,querySnapshotFiltered[index].id.toString());
                        }
                      ,'Do you want to join this subject?',);
                setState(() {
                  reload=!reload;
                });
              },
            );
          });

          return _lastOptions;
        }
    );
  }
}



//I THINK THE BEST SOLUTION WOULD BE TO CREATE SEPARATE CLASS WITH SEARCH METHODE LIKE IN EXAMPLE
//SEARCH METHOD SHOULD RECEIVE STRING QUERY AND BASED ON IT DECIDE IS IT QUERY OR FULL FETCH
//DEAL WITH ASYNC RESPONSE WITH HELP OF THEN SO YOU CAN RETURN MAP OR YOU CAN EVEN MAYBE RETURN
//LIST OF WIDGET SO IT WOULD BE LIKE SRP
