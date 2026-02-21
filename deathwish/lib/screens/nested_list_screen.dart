import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'wish_detail_screen.dart';

class NestedListScreen extends StatefulWidget {
  const NestedListScreen({super.key});

  @override
  State<NestedListScreen> createState() => _NestedListScreenState();
}

class _NestedListScreenState extends State<NestedListScreen> {
  final List<Map<String, dynamic>> _nestedItems = [
    {
      'id': 1,
      'text': 'Travel Goals',
      'isFolder': true,
      'expanded': false,
      'children': [
        {'id': 11, 'text': 'Visit Japan', 'completed': false, 'isFolder': false},
        {'id': 12, 'text': 'See Northern Lights', 'completed': true, 'isFolder': false},
      ]
    },
    {
      'id': 2,
      'text': 'Learn new skills',
      'isFolder': true,
      'expanded': false,
      'children': [
        {'id': 21, 'text': 'Play guitar', 'completed': false, 'isFolder': false},
        {'id': 22, 'text': 'Speak French', 'completed': false, 'isFolder': false},
      ]
    },
    {'id': 3, 'text': 'Run a marathon', 'completed': false, 'isFolder': false},
  ];

  final _itemController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: _nestedItems.length,
                  itemBuilder: (context, index) => _buildNestedItem(_nestedItems[index], 0),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.textOnGradient),
          ),
          const SizedBox(width: 8),
          const Text(
            'Nested Lists',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textOnGradient,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNestedItem(Map<String, dynamic> item, int depth) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(left: depth * 20.0, bottom: 8),
          decoration: BoxDecoration(
            gradient: AppColors.surfaceGradient,
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: item['isFolder']
                ? IconButton(
                    icon: Icon(
                      item['expanded'] ? Icons.expand_less : Icons.expand_more,
                      color: AppColors.primary,
                    ),
                    onPressed: () => setState(() => item['expanded'] = !item['expanded']),
                  )
                : Checkbox(
                    value: item['completed'] ?? false,
                    onChanged: (value) => setState(() => item['completed'] = value ?? false),
                    activeColor: AppColors.primary,
                  ),
            title: GestureDetector(
              onTap: () {
                if (item['isFolder']) {
                  setState(() => item['expanded'] = !item['expanded']);
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WishDetailScreen(
                        wishTitle: item['text'],
                        wishType: 'Nested Item',
                      ),
                    ),
                  );
                }
              },
              child: Text(
                item['text'],
                style: TextStyle(
                  color: item['completed'] == true ? AppColors.textSecondary : AppColors.textPrimary,
                  decoration: item['completed'] == true ? TextDecoration.lineThrough : null,
                  fontWeight: item['isFolder'] ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (item['isFolder'])
                  IconButton(
                    icon: const Icon(Icons.add, color: AppColors.primary),
                    onPressed: () => _addChildItem(item),
                  ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppColors.error),
                  onPressed: () => _deleteItem(item),
                ),
              ],
            ),
          ),
        ),
        if (item['isFolder'] && item['expanded'] && item['children'] != null)
          ...item['children'].map<Widget>((child) => _buildNestedItem(child, depth + 1)),
      ],
    );
  }

  Widget _buildFloatingActionButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: FloatingActionButton(
        onPressed: _showAddDialog,
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: const Icon(Icons.add, color: AppColors.textOnGradient),
      ),
    );
  }

  void _showAddDialog({Map<String, dynamic>? parent}) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            gradient: AppColors.surfaceGradient,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                parent != null ? 'Add to ${parent['text']}' : 'Add New Item',
                style: const TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _itemController,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: const InputDecoration(
                  hintText: 'Enter item name',
                  hintStyle: TextStyle(color: AppColors.textHint),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextButton(
                        onPressed: () => _addItem(false, parent),
                        child: const Text('Add Item', style: TextStyle(color: AppColors.textOnGradient)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [AppColors.info, AppColors.secondary]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextButton(
                        onPressed: () => _addItem(true, parent),
                        child: const Text('Add Folder', style: TextStyle(color: AppColors.textOnGradient)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addItem(bool isFolder, Map<String, dynamic>? parent) {
    if (_itemController.text.isEmpty) return;

    final newItem = {
      'id': DateTime.now().millisecondsSinceEpoch,
      'text': _itemController.text,
      'isFolder': isFolder,
      'completed': false,
      if (isFolder) 'expanded': false,
      if (isFolder) 'children': <Map<String, dynamic>>[],
    };

    setState(() {
      if (parent != null) {
        parent['children'].add(newItem);
      } else {
        _nestedItems.add(newItem);
      }
    });

    _itemController.clear();
    Navigator.pop(context);
  }

  void _addChildItem(Map<String, dynamic> parent) {
    _showAddDialog(parent: parent);
  }

  void _deleteItem(Map<String, dynamic> item) {
    setState(() {
      _nestedItems.remove(item);
      // Also remove from any parent's children
      for (var parentItem in _nestedItems) {
        if (parentItem['children'] != null) {
          parentItem['children'].remove(item);
        }
      }
    });
  }
}