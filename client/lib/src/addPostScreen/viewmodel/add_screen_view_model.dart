
import 'package:flutter/material.dart';
import 'package:flutter_crud/src/homescreen/repository/post_repository.dart';

import 'package:image_picker/image_picker.dart';

class AddPostViewModel extends ChangeNotifier{
  final PostRepository postRepository;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  String? selectedPostImage;

  final ImagePicker _imagePicker = ImagePicker();

  final List<String> listOfPhotos =[
    'https://i.pinimg.com/736x/16/ab/50/16ab501640405bb0503463b634a72cae.jpg', // serious cat
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9gLPphT-nRoobZzrCJbk7-5SPGmPvvL_nug&s', // silly cat
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_i-d6yIFUpUGxo19luw9_OXG2bSr18KM2MQ&s', // angry cat
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4_OnnNWRipITQo-bd-dGcXJzonSdG-M8YmQ&s',
    'https://media.tenor.com/Cse00b9Ls-4AAAAM/goobers.gif',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTdBWB76EZKUgHdARYa-XNyIzoiJiUiyKiFrg&s',
  ];

  AddPostViewModel({required this.postRepository});

  void selectImage(String url){
    selectedPostImage = url;
    notifyListeners();
  }

Future<void> pickImageFromCamera() async {
    final XFile? photo = await _imagePicker.pickImage(source: ImageSource.camera);

    if (photo != null) {
      selectedPostImage = photo.path; 
      notifyListeners();
    }
  }


Future<bool> savePost() async {
  if (nameController.text.isEmpty || descriptionController.text.isEmpty || selectedPostImage == null) {
    return false;
  }
  
  try {
    await postRepository.createPost(
       nameController.text, 
       "profile_pic_url", 
       selectedPostImage!, 
       descriptionController.text
    );
    return true;
  } catch (e) {
    print(e);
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