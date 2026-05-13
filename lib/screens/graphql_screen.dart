import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

const String getCharacters = r'''
  query GetCharacters($page: Int!) {
    characters(page: $page) {
      info { count pages next }
      results { id name status species image }
    }
  }
''';

class GraphqlScreen extends StatefulWidget {
  const GraphqlScreen({super.key});

  @override
  State<GraphqlScreen> createState() => _GraphqlScreenState();
}

class _GraphqlScreenState extends State<GraphqlScreen> {
  int _currentPage = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rick & Morty GraphQL')),
      body: Query(
        options: QueryOptions(
          document: gql(getCharacters),
          variables: {'page': _currentPage},
        ),
        builder: (QueryResult result, {VoidCallback? refetch, FetchMore? fetchMore}) {
          if (result.hasException) {
            return Center(child: Text(result.exception.toString()));
          }

          if (result.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = result.data?['characters'];
          final List results = data?['results'] ?? [];
          final bool hasNext = data?['info']['next'] != null;

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final char = results[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(char['image']),
                      ),
                      title: Text(char['name']),
                      subtitle: Text('${char['status']} · ${char['species']}'),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (_currentPage > 1)
                      ElevatedButton(
                        onPressed: () => setState(() => _currentPage--),
                        child: const Text('Previous'),
                      ),
                    Text('Page $_currentPage'),
                    if (hasNext)
                      ElevatedButton(
                        onPressed: () => setState(() => _currentPage++),
                        child: const Text('Next Page'),
                      ),
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}