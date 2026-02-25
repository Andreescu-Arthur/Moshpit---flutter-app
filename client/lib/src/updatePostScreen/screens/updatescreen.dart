import 'package:flutter/material.dart';
import 'package:flutter_crud/src/homescreen/repository/post_repository.dart';
import 'package:flutter_crud/src/updatePostScreen/viewmodel/update_viewmodel.dart';
import 'package:flutter_crud/src/homescreen/models/post.dart';

class UpdateScreen extends StatefulWidget {
  final PostRepository postRepository;

  const UpdateScreen({super.key, required this.postRepository});

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  late final UpdateViewmodel _viewModel;

  bool _isDataInitialized = false;

  @override
  void initState() {
    super.initState();
    _viewModel = UpdateViewmodel(postRepository: widget.postRepository);
  }


  @override
  void didChangeDependencies(){
    super.didChangeDependencies();

    if(!_isDataInitialized){
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is Post) {
        _viewModel.setInitialData(args);
        _isDataInitialized = true;
      }
    }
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
            title: const Text('Edit Post'),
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

                  const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
                  TextField(
                    controller: _viewModel.descriptionController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Write a cool description...',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async{
                        showDialog(
                          context: context, 
                          barrierDismissible: false,
                          builder: (_) => const Center(child: CircularProgressIndicator())
                        );
                        
                        bool success = await _viewModel.updatePost();

                        if (!context.mounted) return;

                        Navigator.pop(context); // Pop the loading dialog

                        if(success){
                          Navigator.pop(context); // Pop the update screen
                        }else{
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please fill all the fields and select an image!!!')),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('UPDATE'),
                    )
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
