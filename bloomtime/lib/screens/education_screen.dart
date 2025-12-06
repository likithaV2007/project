import 'package:flutter/material.dart';
import '../widgets/accessible_text.dart';
import '../models/social_story.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  final PageController _pageController = PageController();
  int _currentStory = 0;
  
  final List<SocialStory> _stories = [
    SocialStory(
      title: 'What is a Period?',
      content: 'Sometimes, when girls grow up, their body starts to change. One change is called a period or menstruation. A period is normal. It happens to many girls. It means my body is growing up.',
      icon: Icons.favorite,
      color: Colors.pink.shade100,
    ),
    SocialStory(
      title: 'What Happens During a Period?',
      content: 'During a period, a small amount of blood comes from my body. This is normal and healthy. The blood is not because I am hurt. My body is just cleaning itself, like taking a bath inside.',
      icon: Icons.health_and_safety,
      color: Colors.blue.shade100,
    ),
    SocialStory(
      title: 'How Long Does it Last?',
      content: 'A period usually lasts between 3 to 7 days. Everyone is different. I can track my period on my calendar. This helps me know when it might happen next.',
      icon: Icons.calendar_today,
      color: Colors.green.shade100,
    ),
    SocialStory(
      title: 'Staying Clean and Healthy',
      content: 'During my period, I need to change my pad or product every 3-4 hours. I wash my hands before and after. I remove the old pad carefully. I put on a new pad. I wash my hands again.',
      icon: Icons.clean_hands,
      color: Colors.purple.shade100,
    ),
    SocialStory(
      title: 'At School During My Period',
      content: 'If my period starts at school, I can ask my teacher or school nurse for help. I can say: "I need to go to the bathroom" or "I need to see the nurse." I can keep extra pads in my backpack in a small bag.',
      icon: Icons.school,
      color: Colors.orange.shade100,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AccessibleText('Learn About Periods'),
      ),
      body: Column(
        children: [
          _buildProgressIndicator(),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentStory = index;
                });
              },
              itemCount: _stories.length,
              itemBuilder: (context, index) {
                return _buildStoryPage(_stories[index]);
              },
            ),
          ),
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          AccessibleText(
            'Story ${_currentStory + 1} of ${_stories.length}',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const Spacer(),
          Expanded(
            flex: 3,
            child: LinearProgressIndicator(
              value: (_currentStory + 1) / _stories.length,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryPage(SocialStory story) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: story.color,
              shape: BoxShape.circle,
            ),
            child: Icon(
              story.icon,
              size: 60,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 32),
          
          AccessibleText(
            story.title,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 24),
          
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: AccessibleText(
                story.content,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Visual aids section
          if (story.title.contains('Clean')) _buildHygieneSteps(),
          if (story.title.contains('School')) _buildSchoolTips(),
        ],
      ),
    );
  }

  Widget _buildHygieneSteps() {
    return Card(
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const AccessibleText(
              'Step-by-Step Guide:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildStep('1', 'Wash hands', Icons.soap),
            _buildStep('2', 'Remove old pad', Icons.delete),
            _buildStep('3', 'Put on new pad', Icons.add_circle),
            _buildStep('4', 'Wash hands again', Icons.soap),
          ],
        ),
      ),
    );
  }

  Widget _buildSchoolTips() {
    return Card(
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const AccessibleText(
              'What to Remember:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildTip('Keep supplies in backpack', Icons.backpack),
            _buildTip('Ask teacher for help', Icons.person),
            _buildTip('Visit school nurse', Icons.local_hospital),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(String number, String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Theme.of(context).colorScheme.primary,
            child: AccessibleText(
              number,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
          Icon(icon, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: AccessibleText(text),
          ),
        ],
      ),
    );
  }

  Widget _buildTip(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.green.shade700),
          const SizedBox(width: 12),
          Expanded(
            child: AccessibleText(text),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentStory > 0)
            AccessibleButton(
              text: 'Previous',
              onPressed: () {
                _pageController.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
              icon: const Icon(Icons.arrow_back),
            )
          else
            const SizedBox(width: 100),
          
          AccessibleButton(
            text: 'Read Again',
            onPressed: () {
              // TTS will be triggered by the AccessibleText widgets
            },
            icon: const Icon(Icons.volume_up),
          ),
          
          if (_currentStory < _stories.length - 1)
            AccessibleButton(
              text: 'Next',
              onPressed: () {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
              icon: const Icon(Icons.arrow_forward),
            )
          else
            AccessibleButton(
              text: 'Done',
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.check),
            ),
        ],
      ),
    );
  }
}