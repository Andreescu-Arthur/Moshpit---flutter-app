import 'package:flutter/material.dart';
import 'package:flutter_crud/src/homescreen/repository/post_repository.dart';
import '../models/post.dart';

class HomescreenViewmodel extends ChangeNotifier{
  final PostRepository postRepository; // late -> final maybe do this later (lmao u get it?)

  //List<Post> posts=[];

    late final Stream<List<Post>> postsStream;
  
  HomescreenViewmodel({required this.postRepository}){
    postsStream = postRepository.watchPosts();
  }

  // Future<void> loadPosts() async{
  //   posts= await postRepository.getPosts();
  //   notifyListeners();
  // }

  Future<void> refreshPosts() async {
    await postRepository.syncPosts();
  }


  
  Future<void> deletePost(String id) async{
    await postRepository.deletePost(id);
   // await loadPosts();
    //notifyListeners();
  }

  Future<void> addGenericPosts() async{
    await postRepository.createPost(
      'UserName Lmao',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRp8lMOE92n_uev3ytEoVbB9JT-ejulqmu4uA&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRp8lMOE92n_uev3ytEoVbB9JT-ejulqmu4uA&s',
      'description here meow'
    );

    //await loadPosts();

    // posts = postRepository.getPosts();
    // notifyListeners();
  }

}