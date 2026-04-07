import 'package:flutter/material.dart';

enum UiState { loading, empty, error, data }

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  UiState _currentState = UiState.loading;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  // Simulates a network call
  Future<void> _fetchData() async {
    setState(() => _currentState = UiState.loading);
    await Future.delayed(const Duration(seconds: 2));
    
    // testing: change UiState to .data, .empty, .error
    setState(() => _currentState = UiState.data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Catalog'),
        backgroundColor: const Color(0xFF5C5CE0),
        foregroundColor: Colors.white,
      ),
      body: _buildCatalogBody(_currentState),
    );
  }

  Widget _buildCatalogBody(UiState state) {
    switch (state) {
      case UiState.loading:
        return const Center(
          child: CircularProgressIndicator(color: Color(0xFF5C5CE0)),
        );
        
      case UiState.empty:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 16),
              const Text('No products found', style: TextStyle(color: Colors.grey)),
            ],
          ),
        );

      case UiState.error:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.redAccent),
              const SizedBox(height: 16),
              const Text('Something went wrong'),
              const SizedBox(height: 16),
              // Task: Retry button that re-triggers fetch
              ElevatedButton.icon(
                onPressed: _fetchData,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        );

      case UiState.data:
        // Task: GridView.builder for products
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 columns
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: 10, // Mock count
          itemBuilder: (context, index) {
            return _ProductCard(index: index);
          },
        );
    }
  }
}

class _ProductCard extends StatelessWidget {
  final int index;
  const _ProductCard({required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Mock Image Area
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image(
                  image: AssetImage('assets/images/speaker.jpg'),
                  fit: BoxFit.cover,
                ),
              )
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Product #${index + 1}', 
                  style: const TextStyle(fontWeight: FontWeight.bold)),
                const Text('\$29.99', 
                  style: TextStyle(color: Color(0xFF5C5CE0))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}