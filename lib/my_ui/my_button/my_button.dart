import 'package:flutter/material.dart';
import 'package:zoom_app/my_tools/colors.dart';

class MyButton extends StatelessWidget {
  final String txt;
  final VoidCallback onClick;
  const MyButton({super.key,required this.txt,required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ElevatedButton(onPressed:onClick, 
      child: Text(txt,style: TextStyle(
        fontSize: 20),
        ),
        style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50),
        backgroundColor: MyButtonColor,
        foregroundColor: Colors.red,
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(30))
        ),
        
        
             ),
    );
  }
}