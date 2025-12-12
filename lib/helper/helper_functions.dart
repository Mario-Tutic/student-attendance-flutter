

//display error to user
import 'package:flutter/material.dart';

void displayMessageToUser(String message,BuildContext context){
  showDialog(
      context: context,
      builder: (context)=>AlertDialog(
        title: Text('Message'),
        content: Text(message),
      )
  );
}

void yesNoDialog(BuildContext context, Function f,String text) {
  Function onTap=f;
  // set up the buttons
  Widget cancelButton = ElevatedButton(
    style: ButtonStyle(
      elevation: MaterialStateProperty.all(0),
      backgroundColor: MaterialStateProperty.all(Theme.of(context).colorScheme.primary),
    ),
    child: const Text("Cancel"),
    onPressed:  () {
      Navigator.pop(context);
    },
  );
  Widget continueButton = ElevatedButton(
    style: ButtonStyle(
      elevation: MaterialStateProperty.all(0),
      backgroundColor: MaterialStateProperty.all(Theme.of(context).colorScheme.primary),
    ),
    child: const Text("Continue"),
    onPressed:  () {
      onTap();
      //POP ALERT DIALOG
      Navigator.pop(context);
    },
  );
  // set up the AlertDialog
  AlertDialog alert = AlertDialog(
    content: Text(text),
    actions: [
      cancelButton,
      continueButton,
    ],
  );
  // show the dialog
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}