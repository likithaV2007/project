import 'package:flutter/material.dart';
import '../widgets/autism_friendly_button.dart';
import '../utils/app_theme.dart';
import '../services/tts_service.dart';
import '../services/auth_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final AuthService _authService = AuthService();
  bool _darkMode = false;
  bool _lowMotionMode = false;
  bool _ttsEnabled = false;
  bool _sensoryMode = true;
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Settings'),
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
              _buildProfileSection(),
              const SizedBox(height: 24),
              _buildAccessibilitySection(),
              const SizedBox(height: 24),
              _buildPrivacySection(),
              const SizedBox(height: 24),
              _buildSupportSection(),
            ],
          ),
        ),
      ),)
    );
  }

  Widget _buildProfileSection() {
    return _buildSection(
      title: 'Profile',
      icon: Icons.person,
      children: [
        _buildProfileCard(),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: AutismFriendlyButton(
                text: 'Sign Out',
                onPressed: _signOut,
                icon: Icons.logout,
                isPrimary: false,
                isLarge: true,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primaryColor),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              shape: BoxShape.circle,
            ),
            child: _buildUserAvatar(),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildUserInfo(),
          ),
        ],
      ),
    );
  }

  Widget _buildAccessibilitySection() {
    return _buildSection(
      title: 'Accessibility',
      icon: Icons.accessibility,
      children: [
        _buildSwitchTile(
          title: 'Text-to-Speech',
          subtitle: 'Hear content read aloud',
          value: _ttsEnabled,
          onChanged: (value) {
            setState(() {
              _ttsEnabled = value;
            });
            TTSService().setEnabled(value);
            if (value) {
              TTSService().speak('Text to speech enabled');
            }
          },
        ),



      ],
    );
  }

  Widget _buildPrivacySection() {
    return _buildSection(
      title: 'Privacy & Safety',
      icon: Icons.security,
      children: [
        _buildSwitchTile(
          title: 'Notifications',
          subtitle: 'Gentle reminders and tips',
          value: _notificationsEnabled,
          onChanged: (value) {
            setState(() {
              _notificationsEnabled = value;
            });
          },
        ),
 
      ],
    );
  }

  Widget _buildSupportSection() {
    return _buildSection(
      title: 'Help & Support',
      icon: Icons.help,
      children: [
        _buildActionTile(
          title: 'Emergency Contact',
          subtitle: 'Quick access to trusted adult',
          icon: Icons.emergency,
          onTap: _showEmergencyContact,
        ),
        _buildActionTile(
          title: 'How to Use App',
          subtitle: 'Step-by-step guide',
          icon: Icons.help_outline,
          onTap: _showAppTutorial,
        ),
        _buildActionTile(
          title: 'About BloomTime',
          subtitle: 'Version 1.0.0',
          icon: Icons.info,
          onTap: _showAbout,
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
      width: double.infinity,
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

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textMedium,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textMedium,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppTheme.primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () {
          TTSService().speakButtonLabel(title);
          onTap();
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, color: AppTheme.primaryColor, size: 24),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: AppTheme.primaryColor,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _exportData() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Export Data'),
        content: const Text(
          'Your cycle data will be exported as a secure PDF file that you can share with a healthcare provider.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              TTSService().speak('Data export started');
            },
            child: const Text('Export'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This will permanently remove all your data and cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await AuthService().deleteAccount();
              TTSService().speak('Account deleted');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showEmergencyContact() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Emergency Contact'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('If you need immediate help:'),
            SizedBox(height: 16),
            Text(
              '🚨 Emergency: 911',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('📞 Parent/Guardian: (555) 123-4567'),
            SizedBox(height: 8),
            Text('🏥 Doctor: (555) 987-6543'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildUserAvatar() {
    final user = _authService.currentUser;
    if (user?.photoURL != null) {
      return ClipOval(
        child: Image.network(
          user!.photoURL!,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const Icon(
            Icons.person,
            color: AppTheme.primaryColor,
            size: 30,
          ),
        ),
      );
    }
    return const Icon(
      Icons.person,
      color: AppTheme.primaryColor,
      size: 30,
    );
  }

  Widget _buildUserInfo() {
    final user = _authService.currentUser;
    final isAnonymous = user?.isAnonymous ?? true;
    final userName = isAnonymous ? 'Anonymous User' : (user?.displayName ?? 'User');
    final userEmail = isAnonymous ? 'Privacy mode active' : (user?.email ?? 'No email');
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          userName,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          userEmail,
          style: const TextStyle(
            fontSize: 14,
            color: AppTheme.textMedium,
          ),
        ),
        if (!isAnonymous && user != null) ...[
          const SizedBox(height: 4),
          Text(
            'UID: ${user.uid.substring(0, 8)}...',
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textMedium,
            ),
          ),
        ],
      ],
    );
  }

  void _signOut() async {
    await _authService.signOut();
    TTSService().speak('Signed out successfully');
  }

  void _showAppTutorial() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.8,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'How to Use BloomTime 🌸',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTutorialSection('🏠 Home Screen', [
                        '• See your cycle overview and next period prediction',
                        '• Quick actions: "I Started" and "I Finished" buttons',
                        '• Reminders for changing pads and drinking water',
                        '• Quick access to Feel Better, My Routine, and Get Help',
                        '• Today\'s personalized tip for your wellbeing'
                      ]),
                      _buildTutorialSection('📅 Calendar Screen', [
                        '• Visual calendar with red dots for period days',
                        '• Tap any day to see or add details',
                        '• Quick log buttons for mood, flow, and symptoms',
                        '• "Add Entry" for detailed daily check-ins',
                        '• "View Stats" to see your cycle analysis graphs'
                      ]),
                      _buildTutorialSection('📚 Learn Screen', [
                        '• Educational articles about periods and health',
                        '• Step-by-step guides with pictures',
                        '• Social stories to help understand changes',
                        '• All content reviewed by healthcare professionals'
                      ]),
                      _buildTutorialSection('📸 Media Screen', [
                        '• Safe photo tracking (no body photos)',
                        '• Add notes and observations',
                        '• Privacy guidelines clearly explained',
                        '• All photos stored securely on your device'
                      ]),
                      _buildTutorialSection('💝 Feel Better Zone', [
                        '• Pain relief tips: heat therapy, massage, breathing',
                        '• Gentle movement suggestions: stretching, walking',
                        '• Rest and comfort guidance',
                        '• Safe medication information'
                      ]),
                      _buildTutorialSection('⏰ My Routine', [
                        '• Morning and evening checklists',
                        '• Visual progress tracking',
                        '• Quick reminders for period care',
                        '• Time-based guidance (morning, school, home, evening)'
                      ]),
                      _buildTutorialSection('📊 Daily Check-in', [
                        '• Track mood with colorful emoji buttons',
                        '• Record flow intensity (light, medium, heavy)',
                        '• Monitor energy and pain levels with sliders',
                        '• Log symptoms and cravings',
                        '• Get instant personalized analysis and tips'
                      ]),
                      _buildTutorialSection('🆘 Get Help', [
                        '• Emergency contacts for trusted adults',
                        '• Frequently asked questions',
                        '• When to talk to a doctor or parent',
                        '• Crisis support resources'
                      ]),
                      _buildTutorialSection('⚙️ Settings', [
                        '• Turn on Text-to-Speech for audio support',
                        '• Manage notifications and reminders',
                        '• Privacy and safety controls',
                        '• Emergency contact information'
                      ]),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '💡 Remember:',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '• Every person\'s cycle is different - that\'s normal!',
                              style: TextStyle(fontSize: 14),
                            ),
                            Text(
                              '• Track what feels comfortable for you',
                              style: TextStyle(fontSize: 14),
                            ),
                            Text(
                              '• Ask trusted adults when you have questions',
                              style: TextStyle(fontSize: 14),
                            ),
                            Text(
                              '• Your privacy and safety are our top priority',
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Got it! 🌸'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTutorialSection(String title, List<String> points) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 8),
          ...points.map((point) => Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Text(
              point,
              style: const TextStyle(fontSize: 14, height: 1.4),
            ),
          )),
        ],
      ),
    );
  }

  void _showAbout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('About BloomTime'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'BloomTime v1.0.0',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'A safe, gentle, autism-inclusive period tracking app designed specifically for young girls.',
            ),
            SizedBox(height: 16),
            Text(
              'Built with ❤️ for privacy, safety, and understanding.',
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}