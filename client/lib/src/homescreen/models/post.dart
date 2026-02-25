//import 'package:equatable/equatable.dart';

class Post  {

const Post({
    required this.id,
    required this.name,
    required this.profilePicture,
    required this.postPicture,
    required this.description,
});

final String id;
final String name;
final String profilePicture;
final String postPicture;
final String description;

 // @override
 // List<Object?> get props => [id, name, profilePicture, description];

}