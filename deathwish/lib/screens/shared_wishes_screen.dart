import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../services/wish_sharing_service.dart';

class SharedWishesScreen extends StatefulWidget {
  final bool showAppBar;
  
  const SharedWishesScreen({super.key, this.showAppBar = true});

  @override
  State<SharedWishesScreen> createState() => _SharedWishesScreenState();
}

class _SharedWishesScreenState extends State<SharedWishesScreen> {
  static final List<Map<String, dynamic>> _sharedWishes = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    // Check if we received shared data from navigation
    final shareData = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (shareData != null) {
      _addSharedWish(shareData);
    }
  }

  void _addSharedWish(Map<String, dynamic> shareData) {
    final existingIndex = _sharedWishes.indexWhere(
      (wish) => wish['senderName'] == shareData['senderName'] && 
                wish['timestamp'] == shareData['timestamp']
    );
    
    if (existingIndex == -1) {
      setState(() {
        _sharedWishes.insert(0, {
          ...shareData,
          'isNew': true,
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: widget.showAppBar ? AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text(
          'Shared Wishes',
          style: TextStyle(
            color: AppColors.primary, 
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ) : null,
      body: _sharedWishes.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _sharedWishes.length,
              itemBuilder: (context, index) {
                final sharedWish = _sharedWishes[index];
                return _buildSharedWishCard(sharedWish);
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/logo.png.png',
            width: 64,
            height: 64,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.favorite,
                size: 64,
                color: Colors.grey,
              );
            },
          ),
          const SizedBox(height: 16),
          const Text(
            'No shared wishes yet',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Wishes shared by others will appear here',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          // Test button for demonstration
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextButton(
              onPressed: _addTestSharedWish,
              child: const Text(
                'Add Test Shared Wish',
                style: TextStyle(
                  color: AppColors.textOnGradient,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Test deep link button
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primary),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextButton(
              onPressed: _testDeepLink,
              child: const Text(
                'Test Deep Link Dialog',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _testDeepLink() {
    final testShareData = {
      'senderName': 'Likitha V',
      'wishes': [
        {'id': 1, 'text': 'Visit the Northern Lights', 'completed': false, 'isFavorite': true},
        {'id': 2, 'text': 'Write a letter to my family', 'completed': true, 'isFavorite': false},
        {'id': 3, 'text': 'Donate to charity', 'completed': false, 'isFavorite': false},
      ],
      'timestamp': 1768133965386,
    };
    
    WishSharingService.showSharedWishDialog(context, testShareData);
  }

  void _addTestSharedWish() {
    // Test with the exact data from your example
    final testShareData = {
      'senderName': 'Likitha V',
      'wishes': [
        {'id': 1, 'text': 'Visit the Northern Lights', 'completed': false, 'isFavorite': true},
        {'id': 2, 'text': 'Write a letter to my family', 'completed': true, 'isFavorite': false},
        {'id': 3, 'text': 'Donate to charity', 'completed': false, 'isFavorite': false},
      ],
      'timestamp': 1768133965386,
    };
    
    _addSharedWish(testShareData);
  }

  Widget _buildSharedWishCard(Map<String, dynamic> sharedWish) {
    final wishes = List<Map<String, dynamic>>.from(sharedWish['wishes'] ?? []);
    final completedCount = wishes.where((w) => w['completed']).length;
    final totalCount = wishes.length;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.surfaceGradient,
        borderRadius: BorderRadius.circular(12),
        border: sharedWish['isNew'] ? Border.all(color: AppColors.primary, width: 1) : null,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          setState(() {
            sharedWish['isNew'] = false;
          });
          _showWishListDetail(sharedWish);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.primary,
                  child: const Icon(
                    Icons.person,
                    color: Colors.black,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sharedWish['senderName'] ?? 'Unknown',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Death Wish List ($completedCount/$totalCount completed)',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                if (sharedWish['isNew'])
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            // Show preview of first 2 wishes
            ...wishes.take(2).map((wish) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                children: [
                  Icon(
                    wish['completed'] ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: wish['completed'] ? AppColors.success : AppColors.textSecondary,
                    size: 14,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      wish['text'],
                      style: TextStyle(
                        color: wish['completed'] ? AppColors.textSecondary : AppColors.textPrimary,
                        fontSize: 12,
                        decoration: wish['completed'] ? TextDecoration.lineThrough : null,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            )),
            if (wishes.length > 2)
              Text(
                '... and ${wishes.length - 2} more wishes',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showWishListDetail(Map<String, dynamic> sharedWish) {
    final wishes = List<Map<String, dynamic>>.from(sharedWish['wishes'] ?? []);
    
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: const BoxDecoration(
          gradient: AppColors.surfaceGradient,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.textSecondary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${sharedWish['senderName']}\'s Death Wish List',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: wishes.length,
                itemBuilder: (context, index) {
                  final wish = wishes[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.textPrimary.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          wish['completed'] ? Icons.check_circle : Icons.radio_button_unchecked,
                          color: wish['completed'] ? AppColors.success : AppColors.textSecondary,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            wish['text'],
                            style: TextStyle(
                              color: wish['completed'] ? AppColors.textSecondary : AppColors.textPrimary,
                              decoration: wish['completed'] ? TextDecoration.lineThrough : null,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}