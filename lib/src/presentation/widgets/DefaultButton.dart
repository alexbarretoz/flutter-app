import 'package:flutter/material.dart';

class Defaultbutton extends StatelessWidget {


 Function() onPressed;
 String text;
 Color color;
 Color textcolor;
 EdgeInsetsGeometry margin;

 Defaultbutton({
  required this.text,
  required this.onPressed,
  this.color = Colors.white,
  this.textcolor = Colors.black,
  this.margin = const EdgeInsets.only(bottom: 20 , left: 20 , right: 20)

 });

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 45,
      width: MediaQuery.of(context).size.width,
      //alignment: Alignment.center,
      margin: margin,
      child: ElevatedButton(
        onPressed: () {

          onPressed();

        },
        style: ElevatedButton.styleFrom(
        backgroundColor: color
              
        ),
        child: Text(text,
        style: TextStyle(
        color: textcolor,
        fontSize: 18,
        fontWeight: FontWeight.bold
        ),
              
        
        )
        ),
    );
  }
}