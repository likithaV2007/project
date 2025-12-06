import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_theme.dart';
import '../services/tts_service.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final List<LearningCategory> _categories = [
    LearningCategory(
      title: 'What is a Period?',
      description: 'Learn the basics about menstruation',
      icon: Icons.info,
      color: AppTheme.primaryColor,
      stories: [
        'Understanding Your Body',
        'The Menstrual Cycle',
        'Why Periods Happen',
      ],
    ),
    LearningCategory(
      title: 'Hygiene & Care',
      description: 'Step-by-step guides for staying clean and comfortable',
      icon: Icons.clean_hands,
      color: AppTheme.primaryColor,
      stories: [
        'How to Change a Pad',
        'Choosing the Right Products',
        'Staying Clean at School',
      ],
    ),
    LearningCategory(
      title: 'Talking About It',
      description: 'How to communicate with adults and friends',
      icon: Icons.chat,
      color: AppTheme.primaryColor,
      stories: [
        'Talking to Parents',
        'Asking for Help at School',
        'What to Tell Friends',
      ],
    ),
    LearningCategory(
      title: 'Feeling Better',
      description: 'Tips for managing discomfort and emotions',
      icon: Icons.favorite,
      color: AppTheme.primaryColor,
      stories: [
        'Managing Cramps',
        'Dealing with Emotions',
        'Relaxation Techniques',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Learn'),
        backgroundColor: AppTheme.backgroundColor,
      ),
      body: SafeArea(
         child: ScrollConfiguration(
  behavior: const ScrollBehavior().copyWith(overscroll: false),
          
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildCategories(),
            ],
          ),
        ),
      ),)
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryColor, AppTheme.primaryColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Learn & Grow 📚',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppTheme.primaryWhite,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Educational content made just for you',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.primaryWhite,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.volume_up,
                color: AppTheme.primaryWhite,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'Tap any story to hear it read aloud',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.primaryWhite,
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.3, end: 0);
  }

  Widget _buildCategories() {
    return Column(
      children: _categories.asMap().entries.map((entry) {
        final index = entry.key;
        final category = entry.value;
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _buildCategoryCard(category)
              .animate(delay: Duration(milliseconds: 200 * index))
              .fadeIn()
              .slideX(begin: 0.3, end: 0),
        );
      }).toList(),
    );
  }

  Widget _buildCategoryCard(LearningCategory category) {
    return GestureDetector(
      onTap: () {
        TTSService().speak(category.title);
        _showCategoryStories(category);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: category.color.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: category.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                category.icon,
                color: category.color,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: category.color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category.description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textMedium,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${category.stories.length} stories',
                    style: TextStyle(
                      fontSize: 12,
                      color: category.color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: category.color,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  void _showCategoryStories(LearningCategory category) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.textLight.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: category.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      category.icon,
                      color: category.color,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      category.title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: category.color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: category.stories.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildStoryTile(category.stories[index], category.color),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoryTile(String story, Color color) {
    return GestureDetector(
      onTap: () {
        TTSService().speak('Opening story: $story');
        _showStoryContent(story);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(
              Icons.play_circle_fill,
              color: color,
              size: 24,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                story,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: color,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: color,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }

  void _showStoryContent(String story) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StoryContentScreen(title: story),
      ),
    );
  }
}

class LearningCategory {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> stories;

  LearningCategory({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.stories,
  });
}

class StoryContentScreen extends StatelessWidget {
  final String title;

  const StoryContentScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppTheme.backgroundColor,
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Story content would be displayed here with images, text, and audio narration.',
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}