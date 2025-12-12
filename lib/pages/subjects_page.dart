import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_flutter_project/componenets/my_search_bar.dart';
import 'package:my_flutter_project/database/firestore_subjects.dart';
import 'package:my_flutter_project/models/subject_model.dart';

import '../componenets/enrolled_subjects.dart';
import '../helper/helper_functions.dart';

class SubjectsPage extends StatefulWidget {
  const SubjectsPage({super.key});

  @override
  State<SubjectsPage> createState() => _SubjectsPageState();
}

class _SubjectsPageState extends State<SubjectsPage> {

  final FirestoreSubjects firestoreSubjects = FirestoreSubjects();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              const Row(
                children: [
                  Expanded(child: MySearchBar()),
                ],
              ),
              const SizedBox(height: 15,),
              const Row(children: [
                Text('Y O U R  S U B J E C T S')

              ],),
              Expanded(
                child: EnrolledSubjects(),
              ),
            ],
          ),
        ),
      ),



      /*FutureBuilder<List<DocumentSnapshot<Object?>>>(
          future: firestoreSubjects.getEnrolledSubjectsStream(),
          builder: (context,snapshot){

            //check for error
            if(snapshot.hasError){
              displayMessageToUser('Something went wrong', context);
              return Text("Error: ${snapshot.error}");
            }

            //check if we still wait for data if yes show loading circle
            else if(snapshot.connectionState==ConnectionState.waiting){
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            //Show data
            else if(snapshot.hasData){
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          Expanded(child: MySearchBar()),
                        ],
                      ),
                      const SizedBox(height: 15,),
                      const Row(children: [
                        Text('Y O U R  S U B J E C T S')

                      ],),
                      Expanded(
                        child: ListView.builder(
                            itemCount: snapshot.data!.length,
                            itemBuilder: (context,index){
                              final subject=snapshot.data![index];
                              return ListTile(
                                onTap: ()
                                {
                                  Navigator.pushNamed(context,'/subject_details',arguments: SubjectModel(subject.id.toString()));
                                  },
                                title: Text(subject['name']),
                                subtitle: Text(subject['university']),
                              );
                            }
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
            else {
              return const Center(
                child: Text('No data!'),
              );
            }
          }
      )*/
    );
  }
}