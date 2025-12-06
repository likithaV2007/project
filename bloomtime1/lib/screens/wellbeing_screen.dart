import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../services/tts_service.dart';
import '../widgets/autism_friendly_button.dart';

class WellbeingScreen extends StatefulWidget {
  const WellbeingScreen({super.key});

  @override
  State<WellbeingScreen> createState() => _WellbeingScreenState();
}

class _WellbeingScreenState extends State<WellbeingScreen> {
  final TTSService _ttsService = TTSService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Feel Better Zone'),
        backgroundColor: AppTheme.primaryWhite,
        foregroundColor: AppTheme.primaryColor,
        elevation: 0,
      ),
      body: ScrollConfiguration(
  behavior: const ScrollBehavior().copyWith(overscroll: false),
          child:SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeCard(),
            const SizedBox(height: 20),
            _buildPainReliefSection(),
            const SizedBox(height: 20),
            _buildExerciseSection(),
            const SizedBox(height: 20),
            _buildRestSection(),
            const SizedBox(height: 20),
            _buildMedicationSection(),
          ],
        ),
      ),)
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryColor.withOpacity(0.1), AppTheme.secondaryColor.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Icon(Icons.favorite, color: AppTheme.primaryColor, size: 48),
          const SizedBox(height: 12),
          const Text(
            'Take Care of Yourself',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Find gentle ways to feel better during your period',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: AppTheme.textMedium),
          ),
        ],
      ),
    );
  }

  Widget _buildPainReliefSection() {
    return _buildSection(
      title: 'Pain Relief',
      icon: Icons.healing,
      children: [
        _buildOptionCard(
          title: 'Heat Therapy',
          subtitle: 'Use a heating pad or warm bath',
          icon: Icons.local_fire_department,
          color: AppTheme.primaryColor,
          onTap: () => _showPainReliefGuide('heat'),
        ),
        _buildOptionCard(
          title: 'Gentle Massage',
          subtitle: 'Circular motions on your belly',
          icon: Icons.spa,
          color: AppTheme.primaryColor,
          onTap: () => _showPainReliefGuide('massage'),
        ),
        _buildOptionCard(
          title: 'Breathing Exercise',
          subtitle: 'Deep breaths to relax',
          icon: Icons.air,
          color: AppTheme.primaryColor,
          onTap: () => _showBreathingExercise(),
        ),
      ],
    );
  }

  Widget _buildExerciseSection() {
    return _buildSection(
      title: 'Gentle Movement',
      icon: Icons.directions_walk,
      children: [
        _buildOptionCard(
          title: 'Light Stretching',
          subtitle: 'Easy stretches for comfort',
          icon: Icons.self_improvement,
          color: AppTheme.primaryColor,
          onTap: () => _showExerciseGuide('stretching'),
        ),
        _buildOptionCard(
          title: 'Short Walk',
          subtitle: '5-10 minutes outside',
          icon: Icons.directions_walk,
          color: AppTheme.primaryColor,
          onTap: () => _showExerciseGuide('walking'),
        ),
        _buildOptionCard(
          title: 'Yoga Poses',
          subtitle: 'Child\'s pose and cat-cow',
          icon: Icons.fitness_center,
          color: AppTheme.primaryColor,
          onTap: () => _showExerciseGuide('yoga'),
        ),
      ],
    );
  }

  Widget _buildRestSection() {
    return _buildSection(
      title: 'Rest & Comfort',
      icon: Icons.bed,
      children: [
        _buildOptionCard(
          title: 'Cozy Rest Time',
          subtitle: 'Find a comfortable position',
          icon: Icons.bed,
          color: AppTheme.primaryColor,
          onTap: () => _showRestGuide(),
        ),
        _buildOptionCard(
          title: 'Calming Music',
          subtitle: 'Listen to soothing sounds',
          icon: Icons.music_note,
          color: AppTheme.primaryColor,
          onTap: () => _showMusicGuide(),
        ),
      ],
    );
  }

  Widget _buildMedicationSection() {
    return _buildSection(
      title: 'Medicine Information',
      icon: Icons.medical_services,
      children: [
        _buildOptionCard(
          title: 'Pain Medicine Guide',
          subtitle: 'When and how to use safely',
          icon: Icons.medication,
          color: AppTheme.primaryColor,
          onTap: () => _showMedicationGuide(),
        ),
        _buildOptionCard(
          title: 'Ask for Help',
          subtitle: 'When to talk to an adult',
          icon: Icons.help,
          color: AppTheme.primaryColor,
          onTap: () => _showHelpGuide(),
        ),
      ],
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.borderColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppTheme.primaryColor, size: 24),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildOptionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () {
          _ttsService.speakButtonLabel(title);
          onTap();
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color, width: 2),
          ),
          child: Row(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPainReliefGuide(String type) {
    String title, content;
    switch (type) {
      case 'heat':
        title = 'Heat Therapy';
        content = '🔥 Use a heating pad on low heat\n⏰ 15-20 minutes at a time\n🛁 Or take a warm bath\n⚠️ Not too hot - should feel comfortable';
        break;
      case 'massage':
        title = 'Gentle Massage';
        content = '👐 Use gentle circular motions\n🤱 Massage your lower belly\n💆‍♀️ Or ask someone to massage your back\n😌 Stop if it hurts';
        break;
      default:
        return;
    }
    
    _showGuideDialog(title, content);
  }

  void _showBreathingExercise() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Breathing Exercise'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Follow these steps:'),
            SizedBox(height: 16),
            Text('1. 🫁 Breathe in slowly for 4 counts'),
            SizedBox(height: 8),
            Text('2. 🫸 Hold your breath for 4 counts'),
            SizedBox(height: 8),
            Text('3. 🌬️ Breathe out slowly for 6 counts'),
            SizedBox(height: 8),
            Text('4. 🔄 Repeat 5-10 times'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  void _showExerciseGuide(String type) {
    String title, content;
    switch (type) {
      case 'stretching':
        title = 'Light Stretching';
        content = '🤸‍♀️ Gentle knee-to-chest stretch\n🐱 Cat-cow pose on hands and knees\n🧘‍♀️ Seated spinal twist\n⏰ Hold each for 30 seconds';
        break;
      case 'walking':
        title = 'Short Walk';
        content = '🚶‍♀️ Walk at a comfortable pace\n🌳 Fresh air can help you feel better\n⏰ 5-10 minutes is perfect\n🏠 Stay close to home';
        break;
      case 'yoga':
        title = 'Yoga Poses';
        content = '🧘‍♀️ Child\'s pose: kneel and fold forward\n🐱 Cat-cow: arch and round your back\n🦋 Butterfly pose: sit with feet together\n😌 Breathe deeply in each pose';
        break;
      default:
        return;
    }
    
    _showGuideDialog(title, content);
  }

  void _showRestGuide() {
    _showGuideDialog(
      'Cozy Rest Time',
      '🛏️ Find a comfortable position\n🧸 Use pillows for support\n🌡️ Keep the room at a comfortable temperature\n📱 Put devices away for better rest'
    );
  }

  void _showMusicGuide() {
    _showGuideDialog(
      'Calming Music',
      '🎵 Choose soft, slow music\n🔊 Keep volume low\n🎧 Use headphones if others are around\n🌊 Nature sounds can be very relaxing'
    );
  }

  void _showMedicationGuide() {
    _showGuideDialog(
      'Pain Medicine Safety',
      '💊 Only take medicine an adult gives you\n📋 Follow the instructions exactly\n⏰ Don\'t take more than recommended\n🩺 Ask a parent or doctor if you\'re unsure'
    );
  }

  void _showHelpGuide() {
    _showGuideDialog(
      'When to Ask for Help',
      '🚨 Very heavy bleeding (changing pad every hour)\n😰 Severe pain that won\'t go away\n🤒 Fever with your period\n💭 Feeling very worried or scared'
    );
  }

  void _showGuideDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(title),
        content: Text(content),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }
}