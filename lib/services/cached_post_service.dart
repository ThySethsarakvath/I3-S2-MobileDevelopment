import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class CachedPostService {
  final _box = Hive.box<Post>('paginated_posts');
  int _page = 1;
  bool hasMore = true;

  List<Post> getCached() => _box.values.toList();

  void setPage(int page) {
    _page = page;
  }

  Future<void> loadNextPage() async {
    if (!hasMore) return;
    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts?_page=$_page&_limit=10');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List newPosts = jsonDecode(response.body);

        if (newPosts.isEmpty) {
          hasMore = false;
          return;
        }

        for (var item in newPosts) {
          final post = Post.fromJson(item);
          await _box.put(post.id, post);
        }
        
        _page++;
      }
    } catch (e) {
      print('Network error: $e');
    }
  }

  Future<void> clearAndReset() async {
    await _box.clear();
    _page = 1;
    hasMore = true;
  }
}