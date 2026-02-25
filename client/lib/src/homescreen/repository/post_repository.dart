import 'package:drift/drift.dart';
import 'package:dio/dio.dart';
import 'package:signalr_core/signalr_core.dart'; 
import 'package:flutter_crud/src/homescreen/datasource/db/post_local_db.dart';
import '../models/post.dart';
import '../models/dto.dart';

class PostRepository {
  final PostDatabase postDatabase;
  final Dio _http = Dio();
  late HubConnection _hubConnection; 

  final String baseUrl = 'http://192.168.0.38:5120'; 
  final String hubUrl = 'http://192.168.0.38:5120/PostHub'; // Added port 5120

  PostRepository({required this.postDatabase}) {
    _initSignalR();
    syncPosts(); // Changed to public method
  }

  Map<String, dynamic> _normalizeKeys(Map<String, dynamic>? json) {
    if (json == null) return {};
    return json.map((key, value) {
      if (key.isEmpty) return MapEntry(key, value);
      final newKey = key[0].toLowerCase() + key.substring(1);
      return MapEntry(newKey, value);
    });
  }

  Future<void> _initSignalR() async {
    try {
      _hubConnection = HubConnectionBuilder()
          .withUrl(hubUrl)
          .withAutomaticReconnect()
          .build();

      _hubConnection.on("Post_Created", (arguments) async {
         print("SIGNALR: Post Created Received");
         if (arguments != null && arguments.isNotEmpty) {
           final rawData = arguments[0] as Map<String, dynamic>?;
           if (rawData != null) {
             final data = _normalizeKeys(rawData); 
             await _insertLocal(PostMapper.fromJson(data));
           }
         }
      });

      _hubConnection.on("Post_Deleted", (arguments) async {
         print("SIGNALR: Post Deleted Received");
         if (arguments != null && arguments.isNotEmpty) {
           final rawData = arguments[0] as Map<String, dynamic>?;
           if (rawData != null) {
             final data = _normalizeKeys(rawData);
             final dynamic idVal = data['id'];
             if (idVal != null) {
               final int id = idVal is int ? idVal : int.parse(idVal.toString());
               await _deleteLocal(id);
             }
           }
         }
      });

      _hubConnection.on("Post_Updated", (arguments) async {
         print("SIGNALR: Post Updated Received");
         if (arguments != null && arguments.isNotEmpty) {
           final rawData = arguments[0] as Map<String, dynamic>?;
           if (rawData != null) {
             final data = _normalizeKeys(rawData);
             await _updateLocal(PostMapper.fromJson(data));
           }
         }
      });

      await _hubConnection.start();
      print("SignalR: Connected to $hubUrl");
      _syncPendingChanges();
    } catch (e) {
      print("SignalR Initialization Error: $e");
    }
  }

  Future<void> syncPosts() async {
    print("REPO: Syncing posts from server...");
    try {
      final response = await _http.get('$baseUrl/posts');
      final dynamic data = response.data;
      if (data is List) {
        for (var json in data) {
          if (json is Map<String, dynamic>) {
            final normalized = _normalizeKeys(json);
            await _insertLocal(PostMapper.fromJson(normalized));
          }
        }
        print("REPO: Sync completed. Count: ${data.length}");
      }
    } catch (e) {
      print("Sync Error: $e");
    }
  }

  Future<String> _uploadImage(String localPath) async {
    if(localPath.startsWith('http')) return localPath; 
    try{
      String fileName = localPath.split('/').last;
      FormData formData = FormData.fromMap({
          'file': await MultipartFile.fromFile(localPath, filename: fileName),
      });
      final response = await _http.post('$baseUrl/upload', data: formData);
      return response.data['url'] ?? localPath;
    } catch (e) {
      print("Image upload failed, using local path: $e");
      return localPath;
    }
  }

  Stream<List<Post>> watchPosts() {
    return (postDatabase.select(postDatabase.postsLocal)
          ..orderBy([(t) => OrderingTerm.desc(t.id)]))
        .watch()
        .map((localPosts) {
          print("STREAM UPDATED: UI should repaint now. Count: ${localPosts.length}");
          return localPosts
            .map((localItem) => Post(
                  id: localItem.id.toString(),
                  name: localItem.name,
                  profilePicture: localItem.profilePicture,
                  postPicture: localItem.postPicture,
                  description: localItem.description,
                ))
            .toList();
        });
  }

  Future<void> createPost(String name, String profilePicture, String postPicture, String description) async {
    print("REPO: Creating post for $name");
    final String uploadedPostPicture = await _uploadImage(postPicture);
    
    final newPostData = {
      'name': name,
      'profilePicture': profilePicture,
      'postPicture': uploadedPostPicture,
      'description': description
    };

    try {
      final response = await _http.post('$baseUrl/post', data: newPostData);
      
      if (response.data != null && response.data is Map<String, dynamic>) {
        final serverData = _normalizeKeys(response.data);
        print("REPO: Post created on server. ID: ${serverData['id']}");
        await _insertLocal(PostMapper.fromJson(serverData));
      } else {
        throw Exception("Invalid server response: ${response.data}");
      }
      
    } catch (e) {
      print("REPO: Server Error, saving locally for sync. Error: $e");
      final tempId = (DateTime.now().millisecondsSinceEpoch / 1000).round();
      
      await postDatabase.into(postDatabase.postsLocal).insert(
        PostsLocalCompanion.insert(
          id: Value(tempId), 
          name: name,
          profilePicture: profilePicture,
          postPicture: uploadedPostPicture,
          description: description,
          syncStatus: const Value(1),
        ),
      );
    }
  }

  Future<void> deletePost(String id) async {
    final int idInt = int.parse(id);
    try {
      await _http.delete('$baseUrl/post/$idInt');
      await _deleteLocal(idInt);
    } catch (e) {
      print("Delete Server Error: $e");
      await _deleteLocal(idInt);
    }
  }

  Future<void> updatePost(String id, String name, String profilePic, String postPic, String desc) async {
    final int idInt = int.parse(id);
    final updatedData = {
      'name': name,
      'profilePicture': profilePic,
      'postPicture': postPic,
      'description': desc
    };

    try {
      await _http.put('$baseUrl/post/$idInt', data: updatedData);
      await _updateLocalHelper(idInt, name, profilePic, postPic, desc);
    } catch (e) {
      print("Update Server Error: $e");
      await _updateLocalHelper(idInt, name, profilePic, postPic, desc);
    }
  }


  Future<void> _insertLocal(Post post) async {
    try {
      final idInt = int.parse(post.id);
      
      final exists = await (postDatabase.select(postDatabase.postsLocal)
        ..where((tbl) => tbl.id.equals(idInt))).getSingleOrNull();

      if (exists != null) {
        await _updateLocal(post);
      } else {
        await postDatabase.into(postDatabase.postsLocal).insert(
          PostsLocalCompanion.insert(
            id: Value(idInt), 
            name: post.name,
            profilePicture: post.profilePicture,
            postPicture: post.postPicture,
            description: post.description
          ),
          mode: InsertMode.insertOrReplace
        );
      }
      print("DB: Inserted/Updated ID $idInt");
    } catch (e) {
      print("DB INSERT ERROR: $e");
      rethrow;
    }
  }

  Future<void> _deleteLocal(int id) async {
    await (postDatabase.delete(postDatabase.postsLocal)
      ..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> _updateLocal(Post post) async {
    final int idInt = int.parse(post.id);
    await _updateLocalHelper(idInt, post.name, post.profilePicture, post.postPicture, post.description);
  }

  Future<void> _updateLocalHelper(int id, String name, String profilePic, String postPic, String desc) async {
    await (postDatabase.update(postDatabase.postsLocal)
      ..where((tbl) => tbl.id.equals(id)))
      .write(PostsLocalCompanion(
        name: Value(name),
        profilePicture: Value(profilePic),
        postPicture: Value(postPic),
        description: Value(desc),
      ));
  }

  Future<void> _syncPendingChanges() async {
    final unsyncedPosts = await (postDatabase.select(postDatabase.postsLocal)
      ..where((tbl) => tbl.syncStatus.isBiggerThanValue(0))).get();

    if (unsyncedPosts.isEmpty) return;

    print("REPO: Syncing ${unsyncedPosts.length} pending local changes...");

    for (var localPost in unsyncedPosts) {
      try {
        if (localPost.syncStatus == 1) {
          String serverImage = localPost.postPicture;
          
          if (!serverImage.startsWith('http')) {
            serverImage = await _uploadImage(localPost.postPicture);
          }

          final newPostData = {
            'name': localPost.name,
            'profilePicture': localPost.profilePicture,
            'postPicture': serverImage,
            'description': localPost.description
          };

          final response = await _http.post('$baseUrl/post', data: newPostData);
          final serverData = _normalizeKeys(response.data);
          
          await _insertLocal(PostMapper.fromJson(serverData));

        } else if (localPost.syncStatus == 3) {
          await _http.delete('$baseUrl/post/${localPost.id}');
          await _deleteLocal(localPost.id); 

        } else if (localPost.syncStatus == 2) {
          final updatedData = {
            'name': localPost.name,
            'profilePicture': localPost.profilePicture,
            'postPicture': localPost.postPicture,
            'description': localPost.description
          };
          await _http.put('$baseUrl/post/${localPost.id}', data: updatedData);
        }

        await (postDatabase.update(postDatabase.postsLocal)
              ..where((tbl) => tbl.id.equals(localPost.id)))
            .write(PostsLocalCompanion(
              syncStatus: const Value(0),
            ));

      } catch (e) {
        print("Sync Local Change Error: $e");
      }
    }
  }

}