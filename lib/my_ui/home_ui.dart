import 'package:flutter/material.dart';
import 'package:zoom_app/my_ui/contacts_ui.dart';
import 'package:zoom_app/my_ui/meetings_ui.dart';
import 'package:zoom_app/my_ui/saved_ui.dart';
import 'package:zoom_app/my_ui/settings_ui.dart';




class HomeUI extends StatefulWidget {

  @override
  State<HomeUI> createState() => _HomeUIState();
}
class _HomeUIState extends State<HomeUI> {
//const HomeUI({super.key});
int pageIndex =0;
final myPages=[
MeetingsUI(),
SavedUI(),
ContactsUI(),
SettingsUI(),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        elevation: 3,
        backgroundColor: const Color.fromARGB(255, 16, 26, 74),
        title:Text("My Video App"),
        centerTitle: true,
      ),
      body:myPages[pageIndex] ,
      bottomNavigationBar: BottomNavigationBar(
      unselectedItemColor:Colors.white,
      selectedItemColor: Colors.lightGreen,
      onTap: (index){setState(() {pageIndex=index;});},
      currentIndex: pageIndex,


      items: [
        
        BottomNavigationBarItem(
        icon: Icon(Icons.comment_bank),
        label: "New Meet"),
        BottomNavigationBarItem(
        icon: Icon(Icons.lock_clock,),
        label: "Meetings"),
        BottomNavigationBarItem(
        icon: Icon(Icons.person_2_outlined),
        label: "Contact",),
        BottomNavigationBarItem(
        icon: Icon(Icons.settings),
        label: "Settings",)
       
        
        
        ]),
    );
  }
}