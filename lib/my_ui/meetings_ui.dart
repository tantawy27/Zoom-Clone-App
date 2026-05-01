//import 'dart:math';
import 'package:flutter/material.dart';
//import 'package:jitsi_meet_wrapper_platform_interface/jitsi_meeting_listener.dart';
import 'package:zoom_app/my_ui/my_button/my_icons.dart';

class MeetingsUI extends StatelessWidget {
  const MeetingsUI({super.key});
  
 
  //Jitsicode

 // final JitsiMeetingListener _jitsiCode=JitsiMeetingListener();

/*  creatNewMeeting(){

 //   var random=Random();
 //   String roomName =(random.nextInt(10000000)+1000000).toString();

 //   _jitsiCode.CreatMeet(
 //     roomName: roomName, 
      isAudioMuted: true, 
      isVideoMuted: true);
  */ 
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,

        children: [
        MyIcons(icon: Icons.videocam,txt:"New Meeting" , onClick:(){
          print("Join Meeting");}
        ),
        MyIcons(icon: Icons.add_box_rounded,txt:"Join Meenting" , onClick: () {
          print("Join Meeting");
        },),
        MyIcons(icon: Icons.calendar_today,txt:"Schedule" , onClick: () {
          print("Schedule");
        },),
        MyIcons(icon: Icons.arrow_upward_rounded,txt:"Share Your Screen" , onClick: () {
          print("Share Your Screen");
        },),
      ],

      ),


    );
  }
}