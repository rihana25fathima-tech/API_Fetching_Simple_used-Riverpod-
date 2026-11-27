import 'dart:convert';

import 'package:api_fetchingg/model/post_model.dart';
import 'package:http/http.dart' as http;

class PostService {
  Future<PostModel>fetchpostt()async{
  final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1',
);
final response = await http.get(url);
if(response.statusCode == 200){
  final data = jsonDecode(response.body);
return PostModel.fromJson(data);
}else{
  throw Exception("failed to fetch post");
}

  }
}