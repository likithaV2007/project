import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  final _searchController = TextEditingController();
  final List<Map<String, String>> _sampleUsers = [
    {'email': 'john@example.com', 'name': 'John Doe'},
    {'email': 'jane@example.com', 'name': 'Jane Smith'},
    {'email': 'mike@example.com', 'name': 'Mike Johnson'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Add Friends'),
        backgroundColor: AppColors.surface,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search by email',
                hintStyle: const TextStyle(color: AppColors.textSecondary),
                prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _sampleUsers.length,
              itemBuilder: (context, index) {
                final user = _sampleUsers[index];
                final searchQuery = _searchController.text.toLowerCase();
                if (searchQuery.isNotEmpty && 
                    !user['email']!.toLowerCase().contains(searchQuery) &&
                    !user['name']!.toLowerCase().contains(searchQuery)) {
                  return const SizedBox();
                }
                
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Text(user['name']![0].toUpperCase()),
                  ),
                  title: Text(user['name']!, style: const TextStyle(color: AppColors.textPrimary)),
                  subtitle: Text(user['email']!, style: const TextStyle(color: AppColors.textSecondary)),
                  trailing: IconButton(
                    icon: const Icon(Icons.person_add, color: AppColors.primary),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Added ${user['name']} as friend')),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}