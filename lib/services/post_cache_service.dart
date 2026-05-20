import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class PostCacheService {
  Box<Post> get _box => Hive.box<Post>('posts');

  List<Post> getCachedPosts() {
    return _box.values.toList();
  }

  Future<int> syncPosts() async {
    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts?_limit=30');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        int updatedCount = 0;

        for (var item in data) {
          final post = Post.fromJson(item);
          await _box.put(post.id, post); 
          updatedCount++;
        }
        return updatedCount;
      }
      return 0;
    } catch (e) {
      return 0; 
    }
  }

  Future<void> clearCache() async {
    await _box.clear();
  }
}