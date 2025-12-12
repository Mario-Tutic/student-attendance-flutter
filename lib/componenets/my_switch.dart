import 'package:flutter/material.dart';


class MySwitch extends StatefulWidget {

  Widget view1,view2;
  MySwitch({super.key,required this.view1,required this.view2});

  @override
  State<MySwitch> createState() => _MySwitchState();
}

class _MySwitchState extends State<MySwitch> {
  var viewSwitch=false;

  void viewSwitcher(){
    setState(() {
      viewSwitch=!viewSwitch;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              child: viewSwitch?Icon(Icons.circle):Icon(Icons.circle_outlined),
              onTap: (){viewSwitcher();},
            ),
            GestureDetector(
              child: viewSwitch?Icon(Icons.circle_outlined):Icon(Icons.circle),
              onTap: (){viewSwitcher();},
            )
          ],
        ),
        viewSwitch?widget.view1:widget.view2,
      ],
    );
  }
}
