import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../services/tts_service.dart';
import '../widgets/autism_friendly_button.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  final TTSService _ttsService = TTSService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: AppTheme.primaryWhite,
        foregroundColor: AppTheme.primaryColor,
        elevation: 0,
      ),
      body:  ScrollConfiguration(
  behavior: const ScrollBehavior().copyWith(overscroll: false),
          child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEmergencyCard(),
            const SizedBox(height: 20),
            _buildQuickHelpSection(),
            const SizedBox(height: 20),
            _buildFAQSection(),
            const SizedBox(height: 20),
            _buildContactsSection(),
            const SizedBox(height: 20),
            _buildGuidanceSection(),
          ],
        ),
      ),)
    );
  }

  Widget _buildEmergencyCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryColor.withOpacity(0.1), AppTheme.secondaryColor.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3), width: 2),
      ),
      child: Column(
        children: [
          const Icon(Icons.emergency, color: AppTheme.primaryColor, size: 48),
          const SizedBox(height: 12),
          const Text(
            'Emergency Help',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'If you need immediate help or feel scared',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: AppTheme.textMedium),
          ),
          const SizedBox(height: 16),
          AutismFriendlyButton(
            text: 'Get Help Now',
            onPressed: () {
              _ttsService.speak('Emergency contacts');
              _showEmergencyContacts();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuickHelpSection() {
    return _buildSection(
      title: 'Quick Help',
      icon: Icons.help_outline,
      children: [
        _buildHelpCard(
          title: 'Period Started Unexpectedly',
          subtitle: 'What to do right now',
          icon: Icons.warning,
          color: AppTheme.primaryColor,
          onTap: () => _showUnexpectedPeriodGuide(),
        ),
        _buildHelpCard(
          title: 'Heavy Bleeding',
          subtitle: 'When to be concerned',
          icon: Icons.local_hospital,
          color: AppTheme.primaryColor,
          onTap: () => _showHeavyBleedingGuide(),
        ),
        _buildHelpCard(
          title: 'Severe Pain',
          subtitle: 'Pain management and when to get help',
          icon: Icons.healing,
          color: AppTheme.primaryColor,
          onTap: () => _showPainGuide(),
        ),
        _buildHelpCard(
          title: 'At School Help',
          subtitle: 'How to handle periods at school',
          icon: Icons.school,
          color: AppTheme.primaryColor,
          onTap: () => _showSchoolGuide(),
        ),
      ],
    );
  }

  Widget _buildFAQSection() {
    return _buildSection(
      title: 'Frequently Asked Questions',
      icon: Icons.quiz,
      children: [
        _buildFAQItem('How often should I change my pad?', 'Every 4-6 hours, or when it feels full'),
        _buildFAQItem('Is it normal to have cramps?', 'Yes, mild cramps are normal. Severe pain should be checked'),
        _buildFAQItem('Can I exercise during my period?', 'Yes! Light exercise can actually help you feel better'),
        _buildFAQItem('What if I leak at school?', 'Ask to see the nurse or call a trusted adult for help'),
        _buildFAQItem('How long do periods usually last?', 'Usually 3-7 days, but everyone is different'),
      ],
    );
  }

  Widget _buildContactsSection() {
    return _buildSection(
      title: 'Trusted Contacts',
      icon: Icons.contacts,
      children: [
        _buildContactCard('Parent/Guardian', '(555) 123-4567', Icons.family_restroom, AppTheme.primaryColor),
        _buildContactCard('School Nurse', '(555) 234-5678', Icons.local_hospital, AppTheme.primaryColor),
        _buildContactCard('Doctor', '(555) 345-6789', Icons.medical_services, AppTheme.primaryColor),
        _buildContactCard('Emergency', '911', Icons.emergency, AppTheme.primaryColor),
      ],
    );
  }

  Widget _buildGuidanceSection() {
    return _buildSection(
      title: 'Guidance Articles',
      icon: Icons.article,
      children: [
        _buildHelpCard(
          title: 'Understanding Your Body',
          subtitle: 'Learn about period changes',
          icon: Icons.favorite,
          color: AppTheme.primaryColor,
          onTap: () => _showBodyGuide(),
        ),
        _buildHelpCard(
          title: 'Hygiene Tips',
          subtitle: 'Stay clean and comfortable',
          icon: Icons.clean_hands,
          color: AppTheme.primaryColor,
          onTap: () => _showHygieneGuide(),
        ),
        _buildHelpCard(
          title: 'Emotional Support',
          subtitle: 'Dealing with feelings',
          icon: Icons.psychology,
          color: AppTheme.primaryColor,
          onTap: () => _showEmotionalGuide(),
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
        color: AppTheme.primaryWhite,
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

  Widget _buildHelpCard({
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

  Widget _buildFAQItem(String question, String answer) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () {
          _ttsService.speak('$question. $answer');
          _showFAQDialog(question, answer);
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.primaryColor, width: 2),
          ),
          child: Row(
            children: [
              const Icon(Icons.help_outline, color: AppTheme.primaryColor, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  question,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactCard(String name, String number, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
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
                    name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                  Text(
                    number,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textMedium,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => _editContact(name, number),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.edit,
                  color: AppTheme.primaryWhite,
                  size: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOldHelpCard({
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
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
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
              const Icon(Icons.arrow_forward_ios, color: AppTheme.textMedium, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _showEmergencyContacts() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Emergency Contacts'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🚨 Call 911 for medical emergencies'),
            SizedBox(height: 16),
            Text('📞 Parent/Guardian: (555) 123-4567'),
            SizedBox(height: 8),
            Text('🏥 School Nurse: (555) 234-5678'),
            SizedBox(height: 8),
            Text('👩‍⚕️ Doctor: (555) 345-6789'),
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

  void _showUnexpectedPeriodGuide() {
    _showGuideDialog(
      'Period Started Unexpectedly',
      '1. 🧘‍♀️ Stay calm - this is normal\n2. 🚻 Go to the bathroom\n3. 🩲 Use toilet paper temporarily if needed\n4. 🆘 Ask a trusted adult for a pad\n5. 🧼 Wash your hands\n6. 👕 Check if clothes need changing'
    );
  }

  void _showHeavyBleedingGuide() {
    _showGuideDialog(
      'Heavy Bleeding Warning Signs',
      '⚠️ Call an adult if:\n• Changing pad every hour\n• Bleeding for more than 7 days\n• Clots larger than a quarter\n• Feeling dizzy or weak\n• Severe pain that won\'t stop'
    );
  }

  void _showPainGuide() {
    _showGuideDialog(
      'Managing Period Pain',
      '💊 Safe pain relief:\n• Ask adult for appropriate medicine\n• Use heating pad (not too hot)\n• Take warm bath\n• Gentle exercise\n\n🚨 Get help if:\n• Pain is very severe\n• Medicine doesn\'t help\n• You feel faint'
    );
  }

  void _showSchoolGuide() {
    _showGuideDialog(
      'Handling Periods at School',
      '🎒 Be prepared:\n• Keep extra pads in backpack\n• Know where nurse\'s office is\n• Have emergency contact numbers\n\n🆘 If you need help:\n• Ask to see the school nurse\n• Call parent/guardian\n• Ask a trusted teacher'
    );
  }

  void _showBodyGuide() {
    _showGuideDialog(
      'Understanding Your Body',
      '🌸 Normal period changes:\n• Flow may vary each day\n• Mood changes are common\n• Some cramping is normal\n• Cycle length varies (21-35 days)\n\n📚 Learning is ongoing - ask questions!'
    );
  }

  void _showHygieneGuide() {
    _showGuideDialog(
      'Period Hygiene Tips',
      '🧼 Stay clean:\n• Change pad every 4-6 hours\n• Wash hands before and after\n• Shower daily if possible\n• Wear clean underwear\n• Wipe front to back'
    );
  }

  void _showEmotionalGuide() {
    _showGuideDialog(
      'Emotional Support',
      '💭 It\'s normal to feel:\n• Nervous about periods\n• Emotional or moody\n• Worried about leaks\n• Different from usual\n\n🤗 Remember:\n• You\'re not alone\n• It gets easier with time\n• Ask for support when needed'
    );
  }

  void _showFAQDialog(String question, String answer) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(question),
        content: Text(answer),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  void _showContactDialog(String name, String number) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text('Contact $name'),
        content: Text('Phone: $number\n\nWould you like to call this number?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // In a real app, this would initiate a phone call
              _ttsService.speak('Calling $name');
            },
            child: const Text('Call'),
          ),
        ],
      ),
    );
  }

  void _editContact(String name, String currentNumber) {
    final TextEditingController controller = TextEditingController(text: currentNumber);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text('Edit $name Contact'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Update phone number for $name:'),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Phone Number',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.phone),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _ttsService.speak('Contact updated for $name');
              // In a real app, save the updated number
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showGuideDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(title),
        content: 
        SingleChildScrollView(
          child: Text(content),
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
}