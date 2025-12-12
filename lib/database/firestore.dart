import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/*
 This database class stores posts/messages that users have
 published in the app. It is stored in a collection called
 'Posts' in Firebase

 Each post contains:
 - a message
 - email of user
 -timestamp
  */

class FirestoreDatabase{
  //current logged in user
  User? user =FirebaseAuth.instance.currentUser;
  String groupChatID;
  String ?test;
  late final CollectionReference groupChatCollection;

  FirestoreDatabase.named(this.groupChatID){
    groupChatCollection = FirebaseFirestore.instance
        .collection('GroupChat')
        .doc(groupChatID)
        .collection('Messages');
  }

  //post a message
  Future<void> addPost(String message){
    return groupChatCollection.add({
      'UserEmail':user!.email,
      'PostMessage':message,
      'TimeStamp':Timestamp.now(),
    });
  }

  //read posts database(I guess reads them again after posting)
  Stream<QuerySnapshot> getPostsStream(){
    final postsStream= groupChatCollection.
    orderBy('TimeStamp',descending: true).
    snapshots();

    return postsStream;
  }

}