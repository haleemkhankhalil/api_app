import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {

  Future<void> cretedPost()async {
    final response = await http.post(
        Uri.parse("https://jsonplaceholder.typicode.com/posts"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "title": "Flutter",
          "body": "API Learning",
          "userId": 1,
        })
    );
    if(response.statusCode == 201){
      print(response.body);
    }
  }




  Future<void> updatepost() async{
    final response = await http.put(Uri.parse("https://jsonplaceholder.typicode.com/posts/1"),
        headers: { "Content-Type": "application/json"},
        body: jsonEncode({
          "id": 1,
          "title": "Updated Title",
          "body": "Updated Body",
          "userId": 1,

        }));
    if(response.statusCode == 200)
    {
      print(response.body);
    }
  }




  Future<void> deletedpost() async {
    final response = await http.delete(Uri.parse('https://jsonplaceholder.typicode.com/posts/1')

    );
    if(response.statusCode == 200){
      print("delete");
    }
  }


  Future<void> patchpost() async{
    final response = await http.patch(Uri.parse("https://jsonplaceholder.typicode.com/posts/1"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "title": "New Title",
      }),
    );
    if(response.statusCode == 200) {
      print("Put data");
    }
  }


}