import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/postmodel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

List<postmodel> postlist=[];
 Future<List<postmodel>> getpostapi()async {
   final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
   if(response.statusCode == 200){
     List data = jsonDecode(response.body);
     for(Map<String, dynamic> i in data){
       postlist.add(postmodel.fromJson(i));

     }
   } return postlist;
 }
// Uri.parse("https://jsonplaceholder.typicode.com/posts")
  @override
  Widget build(BuildContext context) {
    return Scaffold(
         appBar: AppBar(
         title: Text("API GET"),
          ),

    body:Column(
      children: [
        Expanded(
            child:
              FutureBuilder<List<postmodel>>(
            future: getpostapi(),
            builder: (context, snapshot) {

              if (!snapshot.hasData){
                return const Center(
                    child: CircularProgressIndicator());
              }
              return  ListView.builder(
                  itemCount: postlist.length,
                  itemBuilder: (context, index){
                    return ListTile(
                      title: Text(postlist[index].title.toString()),
                      subtitle: Text(postlist[index].body.toString()),
                    );
                  });





            }))






        ],
    ) ,
    );



        }
}