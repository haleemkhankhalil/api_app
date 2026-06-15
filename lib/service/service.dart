import 'package:http/http.dart' as http;
import 'dart:convert';

Future<List> Fatchproducts()async{
   final response = await http.get(Uri.parse("https://fakestoreapi.com/products")
   );
if (response.statusCode == 200) {
  return jsonDecode(response.body);
}else{
  throw Exception("Failed to load products");
}

}