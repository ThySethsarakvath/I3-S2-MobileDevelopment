import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/post_cache_service.dart';

class PostCacheScreen extends StatefulWidget {
  const PostCacheScreen({super.key});

  @override
  State<PostCacheScreen> createState() => _PostCacheScreenState();
}

class _PostCacheScreenState extends State<PostCacheScreen> {
  final PostCacheService _service = PostCacheService();
  
  List<Post> _posts = [];
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    _posts = _service.getCachedPosts();
    _performSync();
  }

  Future<void> _performSync() async {
    setState(() => _isSyncing = true);
    
    await _service.syncPosts();
    
    if (mounted) {
      setState(() {
        _posts = _service.getCachedPosts();
        _isSyncing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offline-First Posts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () async {
              await _service.clearCache();
              setState(() => _posts = []);
            },
            tooltip: 'Clear Cache',
          )
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: _isSyncing 
              ? const LinearProgressIndicator(color: Colors.orangeAccent)
              : const SizedBox(height: 4.0),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _performSync,
        child: _posts.isEmpty && !_isSyncing
            ? ListView(
                children: const [
                  SizedBox(height: 100),
                  Center(child: Text('Cache is empty. Pull to sync!')),
                ],
              )
            : ListView.builder(
                itemCount: _posts.length,
                itemBuilder: (context, index) {
                  final post = _posts[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text('${post.id}'),
                      ),
                      title: Text(
                        post.title, 
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        post.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}