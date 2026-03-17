import 'package:flutter/material.dart';

class DismissListScreen extends StatefulWidget {
  const DismissListScreen({super.key});

  @override
  State<DismissListScreen> createState() => _DismissListScreenState();
}

class _DismissListScreenState extends State<DismissListScreen> {
  final List<String> _items = ['Item 1', 'Item 2', 'Item 3', 'Item 4'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kéo để xóa'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: _items.isEmpty
          ? const Center(
              child: Text(
                'Danh sách trống',
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return Dismissible(
                  key: Key(item),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    color: Colors.red,
                    child: const Icon(Icons.delete, color: Colors.white, size: 32),
                  ),
                  onDismissed: (_) {
                    setState(() => _items.removeAt(index));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$item đã bị xóa')),
                    );
                  },
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.teal,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      item,
                      style: const TextStyle(fontSize: 18),
                    ),
                    subtitle: const Text('Kéo sang trái để xóa'),
                    trailing: const Icon(Icons.chevron_left, color: Colors.grey),
                  ),
                );
              },
            ),
    );
  }
}
