import 'package:hive/hive.dart';

part 'post.g.dart';

@HiveType(typeId: 1)
class Post extends HiveObject {
  @HiveField(0)
  late int id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  late String body;

  Post();

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post()
      ..id = json['id']
      ..title = json['title']
      ..body = json['body'];
  }
}