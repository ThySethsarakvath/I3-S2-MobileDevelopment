import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/todo_service.dart';

class CrudScreen extends StatefulWidget {
  const CrudScreen({super.key});
  @override
  State<CrudScreen> createState() => _CrudScreenState();
}

class _CrudScreenState extends State<CrudScreen> {
  final TodoService _service = TodoService();
  final TextEditingController _controller = TextEditingController();

  List<Todo> _localTodos = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchInitialData();
  }

  Future<void> _fetchInitialData() async {
    try {
      final data = await _service.getAll();
      setState(() {
        _localTodos = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _refresh() async {
    await _fetchInitialData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CRUD Todos')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Enter task...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () async {
                    if (_controller.text.trim().isEmpty) return;
                    final newTodo = await _service.create(_controller.text);
                    setState(() {
                      _localTodos.insert(0, newTodo);
                      _controller.clear();
                    });
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _localTodos.isEmpty
                ? const Center(child: Text('No todos found.'))
                : ListView.builder(
                    itemCount: _localTodos.length,
                    itemBuilder: (context, index) {
                      final item = _localTodos[index];
                      return Dismissible(
                        key: ValueKey(item.id),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        direction: DismissDirection.endToStart,
                        onDismissed: (direction) async {
                          try {
                            await _service.delete(item.id);
                            setState(() {
                              _localTodos.removeAt(index);
                            });
                          } catch (e) {
                            _refresh();
                          }
                        },
                        child: ListTile(title: Text(item.title)),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
