//import '../datasource/db/post_local_db.dart';

import '../models/post.dart';

extension PostMapper on Post {
  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'name': name,
      'profilePicture': profilePicture,
      'postPicture': postPicture,
      'description': description,
    };
  }

static Post fromJson(Map<String, dynamic> json){
    try {
      return Post(
        id: json['id']?.toString() ?? '0', 
        name: json['name'] ?? 'Unknown User',
        profilePicture: json['profilePicture'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRp8lMOE92n_uev3ytEoVbB9JT-ejulqmu4uA&s',
        postPicture: json['postPicture'] ?? '',
        description: json['description'] ?? '',
      );
    } catch (e) {
      print("PostMapper JSON Error: $e | Data: $json");
      rethrow;
    }
  }
}