import 'package:flutter/material.dart';
import 'package:whatsapp/Pages/call_screen.dart';
import 'package:whatsapp/Pages/camera_screen.dart';
import 'package:whatsapp/Pages/chat_screen.dart';
import 'package:whatsapp/Pages/status_screen.dart';

class WhatappHome extends StatefulWidget {

  @override
  _WhatappHomeState createState() => _WhatappHomeState();
}

class _WhatappHomeState extends State<WhatappHome>
    with SingleTickerProviderStateMixin {
   late TabController _tabController;

  @override
  void initState() {
    //TODO: implement initState
    super.initState();
    _tabController =  TabController(vsync: this, initialIndex: 1, length: 4);
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text("MyChat"), elevation: 0.7, 
      backgroundColor: const Color.fromARGB(255, 44, 64, 74),
      bottom: TabBar(
        controller: _tabController,
        indicatorColor: const Color.fromARGB(255, 239, 236, 236),
        tabs: <Widget>[
        Tab(icon: Icon(Icons.camera_alt)),
        Tab(text: "CHATS"),
        Tab(text: "STATUS"),
        Tab(text: "CALLS"),
        ],
      ),
      actions: <Widget>[Icon(Icons.search),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 5.0)), 
      Icon(Icons.more_vert)],
      ),
      body: TabBarView(
        controller: _tabController,
        children: <Widget>[
          CameraScreen(),
          ChatScreen(),
          StatusScreen(),
          CallScreen(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.background,
        child: Icon(Icons.message,color: Colors.white,),
        onPressed: () => print("open chats"),
      ),
    );
  }
}
