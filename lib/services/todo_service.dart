import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class TodoService {
  static const String _base = 'https://jsonplaceholder.typicode.com';

  // TODO 1: implement getAll() → GET /todos?_limit=20
  Future<List<Todo>> getAll() async {
    final response = await http.get(Uri.parse('$_base/todos?_limit=20'));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((item) => Todo.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load todos');
    }
  }

  // TODO 2: implement create(title) → POST /todos
  Future<Todo> create(String title) async {
    final response = await http.post(
      Uri.parse('$_base/todos'),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({'title': title, 'completed': false, 'userId': 1}),
    );

    if (response.statusCode == 201) {
      return Todo.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to create todo');
    }
  }

  // TODO 3: implement delete(id) → DELETE /todos/:id
  Future<void> delete(int id) async {
    final response = await http.delete(Uri.parse('$_base/todos/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete todo');
    }
  }
}