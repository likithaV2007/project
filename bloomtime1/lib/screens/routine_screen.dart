import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_theme.dart';
import '../services/tts_service.dart';
import '../widgets/autism_friendly_button.dart';

class RoutineScreen extends StatefulWidget {
  const RoutineScreen({super.key});

  @override
  State<RoutineScreen> createState() => _RoutineScreenState();
}

class _RoutineScreenState extends State<RoutineScreen> {
  final TTSService _ttsService = TTSService();
  final List<RoutineTask> _morningTasks = [
    RoutineTask('Wake up gently', Icons.wb_sunny, false),
    RoutineTask('Check if period started', Icons.favorite, false),
    RoutineTask('Change pad if needed', Icons.health_and_safety, false),
    RoutineTask('Wash hands', Icons.wash, false),
    RoutineTask('Drink water', Icons.local_drink, false),
  ];

  final List<RoutineTask> _eveningTasks = [
    RoutineTask('Change pad before bed', Icons.bedtime, false),
    RoutineTask('Wash face and hands', Icons.face, false),
    RoutineTask('Take medicine if needed', Icons.medication, false),
    RoutineTask('Prepare for tomorrow', Icons.schedule, false),
    RoutineTask('Rest well', Icons.bed, false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('My Routines'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.primaryColor,
        elevation: 0,
      ),
      body:
        ScrollConfiguration(
  behavior: const ScrollBehavior().copyWith(overscroll: false),
          child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeCard(),
            const SizedBox(height: 20),
            _buildRoutineSection('Morning Routine', _morningTasks, Icons.wb_sunny),
            const SizedBox(height: 20),
            _buildRoutineSection('Evening Routine', _eveningTasks, Icons.bedtime),
            const SizedBox(height: 20),
            _buildQuickReminders(),
            const SizedBox(height: 20),
            _buildVisualSchedule(),
          ],
        ),
      ),)
    );
  }

 
 Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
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
          const Icon(Icons.local_florist, color: AppTheme.primaryColor, size: 56).animate().scale(delay: 200.ms).then().shimmer(duration: 1000.ms),
          const SizedBox(height: 16),
          const Text(
            'Daily Routines',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Check off tasks as you complete them',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: AppTheme.textMedium),
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.3, end: 0);
  }

  Widget _buildRoutineSection(String title, List<RoutineTask> tasks, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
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
          ...tasks.map((task) => _buildTaskItem(task)).toList(),
          const SizedBox(height: 12),
          _buildProgressBar(tasks),
        ],
      ),
    ).animate(delay: 400.ms).fadeIn().slideX(begin: 0.2, end: 0);
  }

  Widget _buildTaskItem(RoutineTask task) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () {
          setState(() {
            task.isCompleted = !task.isCompleted;
          });
          _ttsService.speak(task.isCompleted ? 'Task completed' : 'Task unchecked');
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: task.isCompleted ? Colors.green : AppTheme.cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: task.isCompleted ? Colors.green : AppTheme.borderColor,
              width: 2,
            ),
          ),
          child: Row(
            children: [
              Icon(
                task.isCompleted ? Icons.local_florist : task.icon,
                color: task.isCompleted ? Colors.white : Colors.green,
                size: 28,
              ).animate(target: task.isCompleted ? 1 : 0).scale().then().shimmer(duration: 500.ms),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 16,
                    color: task.isCompleted ? Colors.white : AppTheme.textMedium,
                    fontWeight: FontWeight.w600,
                    decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar(List<RoutineTask> tasks) {
    final completedTasks = tasks.where((task) => task.isCompleted).length;
    final progress = tasks.isEmpty ? 0.0 : completedTasks / tasks.length;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Progress: $completedTasks/${tasks.length} tasks completed',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.textMedium,
          ),
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: AppTheme.borderColor,
          valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
          minHeight: 8,
        ),
      ],
    );
  }

  Widget _buildQuickReminders() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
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
          const Row(
            children: [
              Icon(Icons.notifications, color: AppTheme.primaryColor, size: 24),
              SizedBox(width: 12),
              Text(
                'Quick Reminders',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildReminderCard('Change pad every 4-6 hours', Icons.schedule, Colors.blue),
          _buildReminderCard('Drink plenty of water', Icons.local_drink, Colors.cyan),
          _buildReminderCard('Take breaks when needed', Icons.pause_circle, Colors.green),
          _buildReminderCard('Ask for help if worried', Icons.help, Colors.orange),
        ],
      ),
    );
  }

  Widget _buildReminderCard(String text, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textMedium,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVisualSchedule() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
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
          const Row(
            children: [
              Icon(Icons.view_timeline, color: AppTheme.primaryColor, size: 24),
              SizedBox(width: 12),
              Text(
                'Visual Schedule',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildScheduleItem('Morning', Icons.wb_sunny, Colors.orange),
              _buildScheduleItem('School', Icons.school, Colors.blue),
              _buildScheduleItem('Home', Icons.home, Colors.green),
              _buildScheduleItem('Evening', Icons.bedtime, Colors.purple),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Tap any time to see what to do during your period',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleItem(String label, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {
        _ttsService.speakButtonLabel(label);
        _showScheduleGuide(label);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showScheduleGuide(String timeOfDay) {
    String content;
    switch (timeOfDay) {
      case 'Morning':
        content = '🌅 Check if your period started\n🚿 Take a shower if you feel comfortable\n🩲 Put on a fresh pad\n🥛 Eat breakfast and drink water';
        break;
      case 'School':
        content = '🎒 Bring extra pads in your backpack\n🚻 Use the bathroom every few hours\n💧 Drink water throughout the day\n🤚 Ask to see the nurse if you need help';
        break;
      case 'Home':
        content = '🏠 Change into comfortable clothes\n🛁 Take a warm bath if it helps\n🍎 Eat healthy snacks\n📚 Do homework in a cozy spot';
        break;
      case 'Evening':
        content = '🌙 Change to a fresh pad before bed\n📱 Set a gentle alarm for tomorrow\n📖 Read or listen to calming music\n😴 Get plenty of rest';
        break;
      default:
        content = 'Take care of yourself during this time.';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text('$timeOfDay Tips'),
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

class RoutineTask {
  final String title;
  final IconData icon;
  bool isCompleted;

  RoutineTask(this.title, this.icon, this.isCompleted);
}