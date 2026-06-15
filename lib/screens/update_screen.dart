import 'dart:convert';

import 'package:api_app/screens/home_screen.dart';
import 'package:api_app/service/api_service.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UpdateScreen extends StatefulWidget {
  const UpdateScreen({super.key});

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {

ApiService api = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("POst api"),),
    body: Column(
      children: [
        ElevatedButton(onPressed: (){
          api.cretedPost();
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("data Post"))


          );
          }, child: Text("POst DATA TO Server")),
     ElevatedButton(onPressed: (){
      api.updatepost();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Update post"),
          ));

     }, child: Text("Update Post")),

ElevatedButton(onPressed: (){
  api.deletedpost();
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Delete Data")));
}, child: Text("delete post")),


    ElevatedButton(onPressed: (){
      api.patchpost();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("patch data")));


    }, child: Text("put update data"))


      ],



    ),
   floatingActionButton: FloatingActionButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));} ));
  }

}