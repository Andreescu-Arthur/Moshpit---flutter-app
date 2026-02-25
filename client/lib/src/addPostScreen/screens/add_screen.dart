import 'package:flutter/material.dart';
import 'package:flutter_crud/src/addPostScreen/viewmodel/add_screen_view_model.dart';
import 'package:flutter_crud/src/homescreen/repository/post_repository.dart';

class AddScreen extends StatefulWidget {
  final PostRepository postRepository;

  const AddScreen({super.key, required this.postRepository});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  late final AddPostViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = AddPostViewModel(postRepository: widget.postRepository);
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return ListenableBuilder(
      listenable: _viewModel, 
      builder: (context, child){
        return Scaffold(
          appBar: AppBar(
            title: const Text('Post something!'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Username:', style: TextStyle(fontWeight: FontWeight.bold)),
                  TextField(
                    controller: _viewModel.nameController,
                    decoration: const InputDecoration(
                      hintText: 'Enter your name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text('Choose a photo',  style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),   
              SizedBox(
                width: double.infinity, 
                child: ElevatedButton.icon(
                onPressed: () => _viewModel.pickImageFromCamera(),
                icon: const Icon(Icons.camera_alt),
                label: const Text("Camera"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white, // Sets icon/text color
                  ),
                ),
              ),

                  const SizedBox(height: 10),
                  SizedBox(
                    height: 200,
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: _viewModel.listOfPhotos.length,
                      itemBuilder: (context, index){
                        final url = _viewModel.listOfPhotos[index];
                        final isSelected = _viewModel.selectedPostImage == url;

                        return GestureDetector(
                          onTap: () => _viewModel.selectImage(url),
                          child: Container(
                            decoration: BoxDecoration(
                              border: 
                                isSelected 
                                ? Border.all(color: Colors.blue, width: 4)
                                : null,
                            ),
                            child: Image.network(url, fit: BoxFit.cover),
                          ),
                        );
                      },
                    )
                  ),
                  const SizedBox(height: 20),

                //   if (_viewModel.selectedPostImage != null)
                // Container(
                //   height: 200,
                //   width: double.infinity,
                //   decoration: BoxDecoration(
                //   border: Border.all(color: Colors.blue, width: 4),
                //   borderRadius: BorderRadius.circular(8),
                // ),
                // child: _viewModel.selectedPostImage!.startsWith('http')
                //   ? Image.network(_viewModel.selectedPostImage!, fit: BoxFit.cover)
                //   : Image.file(_viewModel.selectedPostImage!, fit: BoxFit.cover), // Wait! Image.asset is for assets. We need Image.file!
                //  ),


                  const SizedBox(height: 20),

                  const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
                  TextField(
                    controller: _viewModel.descriptionController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Write a cool description :3',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 30),

                 SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: () async {
      FocusScope.of(context).unfocus();

      // Show loading dialog
      showDialog(
        context: context, 
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator())
      );

      bool success = await _viewModel.savePost();

      if (!context.mounted) return;

      // Close the loading dialog
      Navigator.pop(context); 

      if(success){
        // Navigate back to the Home Screen
        Navigator.pop(context); 
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill all the fields and select an image!!!')),
        );
      }
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    ),
    child: const Text('POST'),
  ),
)
                ],
              )
            )
          ),
        );
      }
      );
  }
}
