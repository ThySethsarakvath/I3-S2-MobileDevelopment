import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class InfiniteScreen extends StatefulWidget {
  const InfiniteScreen({super.key});

  @override
  State<InfiniteScreen> createState() => _InfiniteState();
}

class _InfiniteState extends State<InfiniteScreen> {
  final _scrollCtrl = ScrollController();
  final List<dynamic> _posts = [];
  int _page = 1;
  bool _loading = false;
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    _loadMore();
    
    _scrollCtrl.addListener(() {
      if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 200) {
        if (!_loading && _hasMore) {
          _loadMore();
        }
      }
    });
  }

  Future<void> _loadMore() async {
    setState(() => _loading = true);

    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts?_page=$_page&_limit=10');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List newItems = json.decode(response.body);
        
        setState(() {
          _page++;
          _loading = false;
          if (newItems.isEmpty) {
            _hasMore = false;
          } else {
            _posts.addAll(newItems);
          }
        });
      }
    } catch (e) {
      setState(() => _loading = false);
      debugPrint("Pagination Error: $e");
    }
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Infinite Scroll Posts')),
      body: ListView.builder(
        controller: _scrollCtrl,
        itemCount: _posts.length + (_hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < _posts.length) {
            final post = _posts[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ListTile(
                leading: CircleAvatar(child: Text(post['id'].toString())),
                title: Text(post['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(post['body'], maxLines: 2),
              ),
            );
          } else {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(child: CircularProgressIndicator()),
            );
          }
        },
      ),
    );
  }
}