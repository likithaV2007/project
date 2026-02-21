import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../utils/app_colors.dart';
import 'wish_detail_screen.dart';
import 'main_navigation_wrapper.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen>
    with TickerProviderStateMixin {
  final List<Map<String, dynamic>> _todos = [
    {'id': 1, 'text': 'Buy groceries', 'completed': false, 'priority': 'high', 'dueDate': '2024-01-15', 'isFavorite': false},
    {'id': 2, 'text': 'Call dentist', 'completed': true, 'priority': 'medium', 'dueDate': '2024-01-10', 'isFavorite': true},
    {'id': 3, 'text': 'Finish project report', 'completed': false, 'priority': 'high', 'dueDate': '2024-01-20', 'isFavorite': false},
    {'id': 4, 'text': 'Water plants', 'completed': false, 'priority': 'low', 'dueDate': '2024-01-12', 'isFavorite': false},
    {'id': 5, 'text': 'Schedule meeting', 'completed': true, 'priority': 'medium', 'dueDate': '2024-01-08', 'isFavorite': false},
  ];

  final _controller = TextEditingController();
  final _dueDateController = TextEditingController();
  String _selectedPriority = 'medium';
  bool _isPro = false;
  bool _isSelectionMode = false;
  Set<int> _selectedItems = {};

  late AnimationController _fadeController;
  late AnimationController _progressController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeOutCubic),
    );
    
    _fadeController.forward();
    _progressController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  double get _completionRate {
    if (_todos.isEmpty) return 0.0;
    final completed = _todos.where((item) => item['completed']).length;
    return completed / _todos.length;
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high': return Colors.red;
      case 'medium': return Colors.orange;
      case 'low': return Colors.green;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (!didPop) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        body: Container(
          color: Colors.black,
          child: SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                children: [
                  _buildHeader(),
                  if (!_isPro) _buildProBanner(),
                  _buildProgressSection(),
                  Expanded(
                    child: _buildTodoSection(),
                  ),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: _buildFloatingActionButton(),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Todo List',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textOnGradient,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.info.withOpacity(0.2), AppColors.secondary.withOpacity(0.2)],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.info.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: AppColors.info),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Upgrade to Pro for unlimited todos with deadlines',
              style: TextStyle(color: AppColors.textOnGradient, fontSize: 14),
            ),
          ),
          TextButton(
            onPressed: _showProDialog,
            child: const Text('Upgrade', style: TextStyle(color: AppColors.info, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.surfaceGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.task_alt, color: AppColors.info),
              const SizedBox(width: 8),
              const Text(
                'Task Progress',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: _shareList,
                icon: const Icon(Icons.share, color: AppColors.info, size: 20),
                tooltip: 'Share Todo List',
              ),
              Text(
                '${(_completionRate * 100).toInt()}%',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.info,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AnimatedBuilder(
            animation: _progressAnimation,
            builder: (context, child) {
              return LinearProgressIndicator(
                value: _completionRate * _progressAnimation.value,
                backgroundColor: AppColors.textSecondary.withOpacity(0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.info),
                minHeight: 8,
              );
            },
          ),
          const SizedBox(height: 12),
          Text(
            '${_todos.where((item) => item['completed']).length} of ${_todos.length} completed',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodoSection() {
    final sortedList = [..._todos];
    sortedList.sort((a, b) {
      if (a['completed'] && !b['completed']) return 1;
      if (!a['completed'] && b['completed']) return -1;
      if (a['isFavorite'] && !b['isFavorite']) return -1;
      if (!a['isFavorite'] && b['isFavorite']) return 1;
      return 0;
    });
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListView.builder(
        itemCount: sortedList.length,
        itemBuilder: (context, index) {
          final item = sortedList[index];
          final isSelected = _selectedItems.contains(item['id']);
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              gradient: AppColors.surfaceGradient,
              borderRadius: BorderRadius.circular(16),
              border: isSelected ? Border.all(color: AppColors.primary, width: 2) : null,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: GestureDetector(
                onTap: () {
                  setState(() {
                    item['completed'] = !item['completed'];
                  });
                  _progressController.reset();
                  _progressController.forward();
                },
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: item['completed'] ? AppColors.info : AppColors.textSecondary,
                      width: 2,
                    ),
                    color: item['completed'] ? AppColors.info : Colors.transparent,
                  ),
                  child: item['completed']
                      ? const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 16,
                        )
                      : null,
                ),
              ),
              title: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WishDetailScreen(
                        wishTitle: item['text'],
                        wishType: 'Todo',
                      ),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['text'],
                      style: TextStyle(
                        color: item['completed'] ? AppColors.textSecondary : AppColors.textPrimary,
                        decoration: item['completed'] ? TextDecoration.lineThrough : null,
                        decorationColor: item['completed'] ? AppColors.primary : null,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: _getPriorityColor(item['priority']),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              item['priority'].toUpperCase(),
                              style: TextStyle(
                                color: _getPriorityColor(item['priority']),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'Due: ${item['dueDate']}',
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              trailing: IconButton(
                onPressed: () {
                  setState(() {
                    item['isFavorite'] = !item['isFavorite'];
                  });
                },
                icon: Icon(
                  item['isFavorite'] ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 20,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [AppColors.info, AppColors.secondary]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.info.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: FloatingActionButton(
        onPressed: _addTodo,
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: const Icon(Icons.add, color: AppColors.textOnGradient),
      ),
    );
  }

  void _addTodo() {
    if (!_isPro && _todos.length >= 10) {
      _showProDialog();
      return;
    }
    _showTodoDialog();
  }

  void _showTodoDialog({bool isEdit = false, int? editIndex}) {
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
              const Text(
                'Create Todo',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [AppColors.info, AppColors.secondary]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _showSingleTodoDialog();
                        },
                        child: const Text('Single Task', style: TextStyle(color: AppColors.textOnGradient)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [AppColors.primary, AppColors.secondary]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _showNestedTodoDialog();
                        },
                        child: const Text('Nested Task', style: TextStyle(color: AppColors.textOnGradient)),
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

  void _showSingleTodoDialog() {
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
              const Text(
                'Add Single Task',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _controller,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: const InputDecoration(
                  hintText: 'Enter task',
                  hintStyle: TextStyle(color: AppColors.textHint),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _dueDateController,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: const InputDecoration(
                  hintText: 'Due date (YYYY-MM-DD)',
                  hintStyle: TextStyle(color: AppColors.textHint),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButton<String>(
                value: _selectedPriority,
                dropdownColor: Colors.grey[800],
                style: const TextStyle(color: Colors.white),
                items: ['high', 'medium', 'low'].map((priority) {
                  return DropdownMenuItem(
                    value: priority,
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: _getPriorityColor(priority),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(priority.toUpperCase()),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedPriority = value!;
                  });
                },
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        _controller.clear();
                        _dueDateController.clear();
                        Navigator.pop(context);
                      },
                      child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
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
                        onPressed: () {
                          if (_controller.text.isNotEmpty) {
                            setState(() {
                              final newId = _todos.isEmpty ? 1 : _todos.map((w) => w['id'] as int).reduce((a, b) => a > b ? a : b) + 1;
                              _todos.add({
                                'id': newId,
                                'text': _controller.text,
                                'completed': false,
                                'priority': _selectedPriority,
                                'dueDate': _dueDateController.text.isNotEmpty ? _dueDateController.text : '2024-01-31',
                                'isNested': false,
                                'isFavorite': false,
                              });
                            });
                            _controller.clear();
                            _dueDateController.clear();
                            Navigator.pop(context);
                            _progressController.reset();
                            _progressController.forward();
                          }
                        },
                        child: const Text('Add', style: TextStyle(color: AppColors.textOnGradient)),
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

  void _showNestedTodoDialog() {
    final _subTasksController = TextEditingController();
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
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Add Nested Task',
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _controller,
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: const InputDecoration(
                    hintText: 'Enter main task',
                    hintStyle: TextStyle(color: AppColors.textHint),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _subTasksController,
                  style: const TextStyle(color: AppColors.textPrimary),
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Enter sub-tasks (one per line)',
                    hintStyle: TextStyle(color: AppColors.textHint),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _dueDateController,
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: const InputDecoration(
                    hintText: 'Due date (YYYY-MM-DD)',
                    hintStyle: TextStyle(color: AppColors.textHint),
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButton<String>(
                  value: _selectedPriority,
                  dropdownColor: Colors.grey[800],
                  style: const TextStyle(color: Colors.white),
                  items: ['high', 'medium', 'low'].map((priority) {
                    return DropdownMenuItem(
                      value: priority,
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: _getPriorityColor(priority),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(priority.toUpperCase()),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedPriority = value!;
                    });
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          _controller.clear();
                          _dueDateController.clear();
                          Navigator.pop(context);
                        },
                        child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [AppColors.primary, AppColors.secondary]),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: TextButton(
                          onPressed: () {
                            if (_controller.text.isNotEmpty) {
                              final subTasks = _subTasksController.text.split('\n').where((s) => s.trim().isNotEmpty).toList();
                              setState(() {
                                final newId = _todos.isEmpty ? 1 : _todos.map((w) => w['id'] as int).reduce((a, b) => a > b ? a : b) + 1;
                                _todos.add({
                                  'id': newId,
                                  'text': _controller.text,
                                  'completed': false,
                                  'priority': _selectedPriority,
                                  'dueDate': _dueDateController.text.isNotEmpty ? _dueDateController.text : '2024-01-31',
                                  'isNested': true,
                                  'subTasks': subTasks,
                                  'isFavorite': false,
                                });
                              });
                              _controller.clear();
                              _dueDateController.clear();
                              Navigator.pop(context);
                              _progressController.reset();
                              _progressController.forward();
                            }
                          },
                          child: const Text('Add', style: TextStyle(color: AppColors.textOnGradient)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showProDialog() {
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
              const Icon(Icons.star, color: Colors.amber, size: 48),
              const SizedBox(height: 16),
              const Text(
                'Upgrade to Pro',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              const Column(
                children: [
                  Text('Pro Features:', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),
                  Text('• Unlimited todos', style: TextStyle(color: AppColors.textPrimary)),
                  Text('• Deadline tracking', style: TextStyle(color: AppColors.textPrimary)),
                  Text('• Priority management', style: TextStyle(color: AppColors.textPrimary)),
                  Text('• Task analytics', style: TextStyle(color: AppColors.textPrimary)),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Colors.amber, Colors.orange]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            _isPro = true;
                          });
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Upgraded to Pro!')),
                          );
                        },
                        child: const Text('Upgrade \$9.99', style: TextStyle(color: AppColors.textOnGradient, fontWeight: FontWeight.bold)),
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

  void _shareList() {
    final completedCount = _todos.where((item) => item['completed']).length;
    final totalCount = _todos.length;
    final todoList = _todos.map((item) => '${item['completed'] ? '✓' : '○'} ${item['text']} (${item['priority'].toUpperCase()})').join('\n');
    
    final shareText = '''My Todo List ($completedCount/$totalCount completed):

$todoList

Shared from DeathWish App''';
    
    Share.share(shareText, subject: 'My Todo List');
  }
}