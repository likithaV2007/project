import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/autism_friendly_button.dart';
import '../utils/app_theme.dart';
import '../services/tts_service.dart';
import 'calendar_screen.dart';
import 'learn_screen.dart';
import 'media_screen.dart';
import 'settings_screen.dart';
import 'wellbeing_screen.dart';
import 'routine_screen.dart';
import 'help_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  DateTime? _lastPeriodStart;
  int _cycleDay = 1;

  final List<Widget> _screens = [
    const HomeTab(),
    const CalendarScreen(),
    const LearnScreen(),
    const MediaScreen(),
    const SettingsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    TTSService().speakScreenTitle('Home');
    _checkInitialSetup();
  }

  void _checkInitialSetup() async {
    final prefs = await SharedPreferences.getInstance();
    final setupComplete = prefs.getBool('setupComplete') ?? false;
    
    if (!setupComplete) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, '/setup');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryColor.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
            final screens = ['Home', 'Calendar', 'Learn', 'Media', 'Settings'];
            TTSService().speakScreenTitle(screens[index]);
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppTheme.backgroundColor,
          selectedItemColor: AppTheme.primaryColor,
          unselectedItemColor: AppTheme.textLight,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today),
              label: 'Calendar',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.school),
              label: 'Learn',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.photo_library),
              label: 'Media',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  DateTime? _lastPeriodDate;
  int _periodDuration = 5;
  String _flowIntensity = 'medium';
  int _cycleDay = 1;
  int _daysUntilNext = 28;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final lastPeriodString = prefs.getString('lastPeriodDate');
    
    if (lastPeriodString != null) {
      setState(() {
        _lastPeriodDate = DateTime.parse(lastPeriodString);
        _periodDuration = prefs.getInt('periodDuration') ?? 5;
        _flowIntensity = prefs.getString('flowIntensity') ?? 'medium';
        _calculateCycleInfo();
      });
    }
  }

  void _calculateCycleInfo() {
    if (_lastPeriodDate != null) {
      final now = DateTime.now();
      final daysSinceLastPeriod = now.difference(_lastPeriodDate!).inDays;
      _cycleDay = (daysSinceLastPeriod % 28) + 1;
      _daysUntilNext = 28 - _cycleDay + 1;
      if (_daysUntilNext <= 0) _daysUntilNext = 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('BloomTime'),
        backgroundColor: AppTheme.backgroundColor,
        foregroundColor: AppTheme.secondaryColor,
        elevation: 0,
      ),
      body: SafeArea(
         child: ScrollConfiguration(
  behavior: const ScrollBehavior().copyWith(overscroll: false),
          
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWelcomeCard(),
              const SizedBox(height: 24),
              //_buildQuickActions(),
             // const SizedBox(height: 24),
              _buildCycleOverview(),
              const SizedBox(height: 24),
              _buildReminderTiles(),
              const SizedBox(height: 24),
              _buildNavigationGrid(context),
              const SizedBox(height: 24),
              _buildTodaysTips(),
            ],
          ),
        ),
      ),)
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hello! 👋',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppTheme.primaryWhite,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'How are you feeling today?',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.primaryWhite,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.local_florist,
                color: AppTheme.primaryWhite,
                size: 20,
              ).animate().scale(delay: 300.ms).then().shimmer(duration: 800.ms),
              const SizedBox(width: 8),
              Text(
                'Day $_cycleDay of your cycle',
                style: const TextStyle(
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

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: AutismFriendlyButton(
                text: 'I Started',
                onPressed: () {},
                icon: Icons.play_circle_fill,
                isLarge: true,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: AutismFriendlyButton(
                text: 'I Finished',
                onPressed: () {},
                icon: Icons.stop_circle,
                isPrimary: false,
                isLarge: true,
              ),
            ),
          ],
        ),
      ],
    ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.3, end: 0);
  }

  Widget _buildCycleOverview() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(24),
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
          const Text(
            'Cycle Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 16),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard('Next Period', '$_daysUntilNext days', Icons.calendar_today),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard('Last Period', '$_periodDuration days', Icons.refresh),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.3, end: 0);
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppTheme.primaryColor, size: 24),
          const SizedBox(height: 8),
          FittedBox(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
          FittedBox(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textLight,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReminderTiles() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Reminders',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildReminderCard(
                'Change Pad',
                'Every 4-6 hours',
                Icons.health_and_safety,
                Colors.blue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildReminderCard(
                'Drink Water',
                'Stay hydrated',
                Icons.local_drink,
                Colors.cyan,
              ),
            ),
          ],
        ),
      ],
    ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.3, end: 0);
  }

  Widget _buildReminderCard(String title, String subtitle, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textMedium,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textMedium,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationGrid(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Access',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 120,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildNavCard('Feel Better', Icons.favorite, Colors.pink, () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const WellbeingScreen()));
              }),
              const SizedBox(width: 12),
              _buildNavCard('My Routine', Icons.schedule, Colors.purple, () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const RoutineScreen()));
              }),
              const SizedBox(width: 12),
              _buildNavCard('Get Help', Icons.help, Colors.orange, () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const HelpScreen()));
              }),
            ],
          ),
        ),
      ],
    ).animate(delay: 500.ms).fadeIn().slideY(begin: 0.3, end: 0);
  }

  Widget _buildNavCard(String title, IconData icon, Color color, VoidCallback onTap) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: GestureDetector(
        onTap: () {
          TTSService().speakButtonLabel(title);
          onTap();
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTodaysTips() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(24),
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
              const Icon(Icons.local_florist, color: AppTheme.primaryColor).animate().rotate(delay: 500.ms),
              const SizedBox(width: 8),
              const Text(
                'Today\'s Tip',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Remember to drink plenty of water and get enough rest. Your body is doing amazing work!',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textMedium,
              height: 1.4,
            ),
          ),
        ],
      ),
    ).animate(delay: 600.ms).fadeIn().slideY(begin: 0.3, end: 0);
  }
}