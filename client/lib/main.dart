import 'package:flutter/material.dart';
import 'package:flutter_crud/src/addPostScreen/screens/add_screen.dart';
import 'package:flutter_crud/src/homescreen/datasource/db/post_local_db.dart';
import 'package:flutter_crud/src/homescreen/repository/post_repository.dart';
import 'package:flutter_crud/src/homescreen/screens/homescreen.dart';
import 'package:flutter_crud/src/updatePostScreen/screens/updatescreen.dart';



void main(){

  final postDatabase = PostDatabase();
  final postRepository = PostRepository(postDatabase: postDatabase);

  runApp(
    MyApp(postRepository: postRepository),
  );

}

class MyApp extends StatelessWidget{
  const MyApp({
    super.key,
    required this.postRepository,
  });
  
  final PostRepository postRepository;

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Flutter Crud App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
       ),
       initialRoute: '/home',
       routes: {
          '/home': (context) => Homescreen(postRepository: postRepository),
          '/addPost' : (context)=>AddScreen(postRepository: postRepository),
          '/updatePost': (context)=>UpdateScreen(postRepository: postRepository)
          
       },
    );
  }
}