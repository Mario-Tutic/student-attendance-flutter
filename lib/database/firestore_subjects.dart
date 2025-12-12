import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


class FirestoreSubjects{
  //current logged in user
  User? user =FirebaseAuth.instance.currentUser;

  //REFERENCES ON SUBJECTS AND ENROLLMENTS
  final CollectionReference subjects = FirebaseFirestore.instance.collection('Subjects');
  final CollectionReference enrollments = FirebaseFirestore.instance.collection('Enrollments');


  //ENROLLED SUBJECTS STREAM

  Future<List<DocumentSnapshot<Object?>>> getEnrolledSubjectsStream() async {

    //THIS LIST CONTAINS ID-S OF SUBJECTS IN WHICH IS THE CURRENT USER ENROLLED
    //SHOULD GET THAT INFO FROM QUERYING ENROLLMENTS BY userID

    final valuesToQuery=await enrollments.where('studentId',isEqualTo:user!.email.toString()).get();

    final valuesToQueryStream = await enrollments.where('studentId',isEqualTo:user!.email.toString()).snapshots();


    //QUERYING AGAINST ARRAY IS NOT POSSIBLE(NO SUCH METHOD) SO I WILL NEED TO DO
    //MULTIPLE QUERIES AND MERGE THOSE RESULTS
    List<DocumentSnapshot<Object?>> querySnapshots = [];

    for (QueryDocumentSnapshot<Object?> item in valuesToQuery.docs ) {
      DocumentSnapshot<Object?> snapshot = await subjects.doc(item['subjectId']).get();
      if(snapshot.exists){
        querySnapshots.add(snapshot);
      }
    }

    return querySnapshots;

  }
}