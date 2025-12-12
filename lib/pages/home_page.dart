import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_flutter_project/componenets/my_drawer.dart';
import 'package:my_flutter_project/componenets/my_messenger.dart';
import 'package:my_flutter_project/componenets/my_post_button.dart';
import 'package:my_flutter_project/componenets/my_textfield.dart';
import 'package:my_flutter_project/database/firestore.dart';
import 'package:my_flutter_project/pages/subjects_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text('H O M E'),
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 0,
      ),
      drawer: MyDrawer(),
      body: SubjectsPage(),
    );
  }
}
