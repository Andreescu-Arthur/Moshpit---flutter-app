
import 'package:flutter/material.dart';
import 'package:flutter_crud/src/homescreen/repository/post_repository.dart';
import 'package:flutter_crud/src/homescreen/models/post.dart';


class UpdateViewmodel extends ChangeNotifier{
  final PostRepository postRepository;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  String? selectedPostImage;
  String? postId;

  final List<String> listOfPhotos =[
    'https://i.pinimg.com/736x/16/ab/50/16ab501640405bb0503463b634a72cae.jpg', // serious cat
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9gLPphT-nRoobZzrCJbk7-5SPGmPvvL_nug&s', // silly cat
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_i-d6yIFUpUGxo19luw9_OXG2bSr18KM2MQ&s', // angry cat
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4_OnnNWRipITQo-bd-dGcXJzonSdG-M8YmQ&s',
    'https://media.tenor.com/Cse00b9Ls-4AAAAM/goobers.gifhttps://media.tenor.com/Cse00b9Ls-4AAAAM/goobers.gif',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTdBWB76EZKUgHdARYa-XNyIzoiJiUiyKiFrg&s', // angry cat
  ];

  UpdateViewmodel({required this.postRepository});

  void selectImage(String url){
    selectedPostImage = url;
    notifyListeners();
  }

  void setInitialData(Post post){
    postId = post.id;
    nameController.text = post.name;
    descriptionController.text = post.description;
    selectedPostImage=post.postPicture;
  }


Future<bool> updatePost() async { // 1. Make Future
   if(nameController.text.isEmpty || descriptionController.text.isEmpty || selectedPostImage == null || postId == null){
     return false;
   }

   try {
     await postRepository.updatePost(
       postId!, 
       nameController.text, 
       'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRp8lMOE92n_uev3ytEoVbB9JT-ejulqmu4uA&s', 
       selectedPostImage!, 
       descriptionController.text
     );
     return true;
   } catch (e) {
     print("Update error: $e");
     return false;
   }
}
  @override
  void dispose(){
    nameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

}