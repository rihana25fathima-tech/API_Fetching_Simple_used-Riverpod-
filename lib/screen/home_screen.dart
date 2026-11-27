import 'package:api_fetchingg/providers/post_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final postState = ref.watch(postProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("home screen"),
        centerTitle: true,
      ),
      body:
      postState.when( loading: () => Center(child: CircularProgressIndicator(),),
      error: (error, stackTrace) => Center(child: Text(error.toString()),),
      data: (data) => 
       Column(
        mainAxisAlignment: MainAxisAlignment.center,
         children: [
          Text('user id : ${data.userId}'),
          
          Text('id : ${data.id}'),
          Text('title : ${data.title}'),
          Text('body : ${data.body}'),
         ],
      ),
      )
    );
  }
}