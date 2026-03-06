import 'package:flutter/material.dart';
import 'package:pertemuan_widget/pages/detail_page.dart';
import 'package:pertemuan_widget/pages/login_page.dart';

class HomePage extends StatefulWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Whatsapp test',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            onPressed: (){
              Navigator.pushAndRemoveUntil(
                context, 
                MaterialPageRoute(builder: (context) => LoginPage()), 
                (route) => false
              );
            }, 
            icon: Icon(Icons.logout)
          )
        ],
      ),

      body: Column(
        children: [
          Text(widget.username),
          ElevatedButton(
            onPressed: (){
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => DetailPage())
              );
            }, 
            child: Text("Halaman detail")
          )
        ],
      ),
    );
  }
}