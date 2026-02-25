import 'package:flutter/material.dart';
import 'package:flutter_crud/src/homescreen/repository/post_repository.dart';
import 'package:flutter_crud/src/homescreen/viewmodel/homescreen_viewmodel.dart';
import '../models/post.dart';
import 'dart:io';



class Homescreen extends StatefulWidget {
  const Homescreen({super.key, required this.postRepository});

  final PostRepository postRepository;

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  late final HomescreenViewmodel _viewmodel;



  @override
  void initState() {
    super.initState();
    _viewmodel = HomescreenViewmodel(postRepository: widget.postRepository);
    //_viewmodel.loadPosts();
  }



  void _showOptions(BuildContext context, Post post) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.edit, color: Colors.blue),
                title: const Text('Update Post'),
                onTap: () async {
                  Navigator.pop(context); 
                  await Navigator.pushNamed(
                    context, 
                    '/updatePost',
                    arguments: post, 
                  );
                  //_viewmodel.loadPosts();
                },
              ),
              

              
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text('Delete Post'),
                onTap: () {
                  Navigator.pop(context);

                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text("Delete Post?"),
                        content: const Text("Are you sure you want to delete this post? This cannot be undone."),
                        actions: [
                          TextButton(
                            child: const Text("Cancel"),
                            onPressed: () {
                              Navigator.pop(context); // Close the dialog
                            },
                          ),
                          TextButton(
                            child: const Text("Delete", style: TextStyle(color: Colors.red)),
                            onPressed: () {
                              // widget.postRepository.deletePost(post.id);
                              _viewmodel.deletePost(post.id);
                              
                              Navigator.pop(context); 

                              //_viewmodel.loadPosts();

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Post deleted successfully')),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.deepOrange,
            title: const Text(
              'Home Screen',
              style: TextStyle(color: Colors.white),
            ),
          ),
          body: RefreshIndicator(
            onRefresh: () => _viewmodel.refreshPosts(),
            child: StreamBuilder<List<Post>>(
              stream: _viewmodel.postsStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                final posts = snapshot.data ?? [];

                if (posts.isEmpty) {
                  return const Center(
                    child: SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: SizedBox(
                        height: 400,
                        child: Center(child: Text('No posts available. Pull to refresh!')),
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return GestureDetector(
                      onLongPress: (){
                        _showOptions(context, post);
                      },
                      child: Card(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        title: Text(post.name),

                        // subtitle: Text(post.description),
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(post.profilePicture),
                          backgroundColor: Colors.grey[200],
                        ),
                      ),

                      Container(
                        height: 300,
                        width: double.infinity,
                        color: Colors.grey[300],
                        child: SmartImage(
                          path: post.postPicture, 
                          fit: BoxFit.cover,
                        ),
                      ),
                      ListTile(subtitle: Text(post.description)),
                    ],
                  ),
                ),
                );
              },
            );
              },
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.pushNamed(context, '/addPost');
              //_viewmodel.loadPosts();
            },
            child: const Icon(Icons.add),
          ),
        );

  }



  
}

class SmartImage extends StatelessWidget {
  final String path;
  final BoxFit fit;

  const SmartImage({super.key, required this.path, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    if (path.startsWith('http')) {
      return Image.network(
        path,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
           return const Center(child: Icon(Icons.broken_image, color: Colors.grey));
        },
      );
    } else {
      return Image.file(
        File(path), // Requires import 'dart:io';
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
           return const Center(child: Text("Image not found on disk"));
        },
      );
    }
  }
}

