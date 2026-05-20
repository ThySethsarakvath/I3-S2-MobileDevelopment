import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/cached_post_service.dart';

class PaginatedScreen extends StatefulWidget {
  const PaginatedScreen({super.key});

  @override
  State<PaginatedScreen> createState() => _PaginatedScreenState();
}

class _PaginatedScreenState extends State<PaginatedScreen> {
  final CachedPostService _service = CachedPostService();
  final ScrollController _scrollCtrl = ScrollController();
  
  List<Post> _posts = [];
  bool _loading = false;
  bool _isFromCache = true;

  @override
  void initState() {
    super.initState();
    
    _posts = _service.getCached();
    
    if (_posts.isEmpty) {
      _isFromCache = false;
      _loadMore();
    } else {
      _isFromCache = true;
      _service.setPage((_posts.length / 10).ceil() + 1);
    }

    _scrollCtrl.addListener(() {
      if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 200) {
        if (!_loading && _service.hasMore) {
          _loadMore();
        }
      }
    });
  }

  Future<void> _loadMore() async {
    setState(() => _loading = true);
    
    await _service.loadNextPage();
    
    if (mounted) {
      setState(() {
        _posts = _service.getCached();
        _isFromCache = false;
        _loading = false;
      });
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
      appBar: AppBar(
        title: const Text('Paginated Cache'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _isFromCache ? Colors.orange : Colors.green,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _isFromCache ? 'From cache' : 'Live data',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Clear Cache & Restart',
            onPressed: () async {
              await _service.clearAndReset();
              setState(() {
                _posts = [];
                _isFromCache = false;
              });
              _loadMore();
            },
          )
        ],
      ),
      body: ListView.builder(
        controller: _scrollCtrl,
        itemCount: _posts.length + 1,
        itemBuilder: (context, index) {
          
          if (index < _posts.length) {
            final post = _posts[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.indigo,
                  child: Text('${post.id}', style: const TextStyle(color: Colors.white, fontSize: 12)),
                ),
                title: Text(post.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(post.body, maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
            );
          } 
          
          else {
            if (_loading) {
              return _buildShimmerLoader();
            } else if (!_service.hasMore) {
              return const Padding(
                padding: EdgeInsets.all(20.0),
                child: Center(child: Text('— End of list —', style: TextStyle(color: Colors.grey))),
              );
            } else {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton(
                  onPressed: _loadMore,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                    backgroundColor: Colors.indigo,
                  ),
                  child: const Text(
                    'Load More',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              );
            }
          }
        },
      ),
    );
  }

  // Shimmer skeleton loader while fetching
  Widget _buildShimmerLoader() {
    return Column(
      children: List.generate(3, (index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
            ),
            title: Container(
              height: 12,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    height: 10,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}