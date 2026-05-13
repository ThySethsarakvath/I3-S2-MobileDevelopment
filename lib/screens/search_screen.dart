import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchState();
}

class _SearchState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  Timer? _debounce;
  List<dynamic> _results = [];
  bool _isSearching = false;

  void _onSearch(String query) {
    // TODO 1: Start a Timer(400ms) that calls _fetch(query)
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    
    setState(() {
      _isSearching = true;
    });

    _debounce = Timer(const Duration(milliseconds: 400), () {
      _fetch(query);
    });
  }

  Future<void> _fetch(String query) async {
    if (query.isEmpty) {
      setState(() {
        _results = [];
        _isSearching = false;
      });
      return;
    }

    // TODO 2: GET https://jsonplaceholder.typicode.com/posts?q=<query>
    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts?q=$query');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        setState(() {
          _results = json.decode(response.body);
          _isSearching = false;
        });
      }
    } catch (e) {
      setState(() => _isSearching = false);
      debugPrint('Search error: $e');
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _debounce?.cancel(); // Important: cancel timer to avoid memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: TextField(
            controller: _ctrl,
            onChanged: _onSearch,
            autofocus: true,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'Search posts...',
              hintStyle: TextStyle(color: Colors.white70),
              border: InputBorder.none,
            ),
          ),
          backgroundColor: Colors.blueGrey[900],
        ),
        // TODO 3: Show _results in a ListView
        body: _isSearching
            ? const Center(child: CircularProgressIndicator())
            : _results.isEmpty
                ? Center(
                    child: Text(
                      _ctrl.text.isEmpty ? 'Start typing to search' : 'No results found',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: _results.length,
                    itemBuilder: (context, index) {
                      final post = _results[index];
                      return ListTile(
                        leading: const Icon(Icons.article_outlined),
                        title: Text(post['title'] ?? 'No Title'),
                        subtitle: Text(
                          post['body'] ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    },
                  ),
      );
}