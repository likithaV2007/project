import 'package:flutter/material.dart';
import '../services/tts_service.dart';
import '../services/auth_service.dart';
import '../widgets/accessible_text.dart';
import 'auth_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TTSService _ttsService = TTSService();
  bool _ttsEnabled = true;
  double _speechRate = 0.5;
  double _volume = 0.8;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() {
    setState(() {
      _ttsEnabled = _ttsService.isEnabled;
      _speechRate = _ttsService.speechRate;
      _volume = _ttsService.volume;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AccessibleText('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAccessibilitySection(),
            const SizedBox(height: 24),
            _buildPrivacySection(),
          ],
        ),
      ),
    );
  }

  Widget _buildAccessibilitySection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AccessibleText(
              'Accessibility',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            
            // Text-to-Speech Toggle
            SwitchListTile(
              title: const AccessibleText('Voice Reading'),
              subtitle: const AccessibleText('Tap text to hear it spoken aloud'),
              value: _ttsEnabled,
              onChanged: (value) async {
                setState(() {
                  _ttsEnabled = value;
                });
                await _ttsService.setEnabled(value);
                if (value) {
                  _ttsService.speak('Voice reading is now enabled');
                }
              },
            ),
            
            if (_ttsEnabled) ...[
              const SizedBox(height: 16),
              
              // Speech Rate Slider
              AccessibleText(
                'Speech Speed: ${(_speechRate * 2).toStringAsFixed(1)}x',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              Slider(
                value: _speechRate,
                min: 0.1,
                max: 1.0,
                divisions: 9,
                onChanged: (value) {
                  setState(() {
                    _speechRate = value;
                  });
                },
                onChangeEnd: (value) async {
                  await _ttsService.setSpeechRate(value);
                  _ttsService.speak('Speech speed adjusted');
                },
              ),
              
              const SizedBox(height: 16),
              
              // Volume Slider
              AccessibleText(
                'Volume: ${(_volume * 100).round()}%',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              Slider(
                value: _volume,
                min: 0.0,
                max: 1.0,
                divisions: 10,
                onChanged: (value) {
                  setState(() {
                    _volume = value;
                  });
                },
                onChangeEnd: (value) async {
                  await _ttsService.setVolume(value);
                  _ttsService.speak('Volume adjusted');
                },
              ),
              
              const SizedBox(height: 16),
              
              // Test TTS Button
              AccessibleButton(
                text: 'Test Voice',
                onPressed: () {
                  _ttsService.speak('This is how the voice reading sounds. You can adjust the speed and volume above.');
                },
                icon: const Icon(Icons.volume_up),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPrivacySection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AccessibleText(
              'Privacy & Data',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            
            const AccessibleText(
              'Your data stays on your device. We never share your personal information.',
            ),
            
            const SizedBox(height: 16),
            
            AccessibleButton(
              text: 'Export My Data',
              onPressed: () {
                // TODO: Implement data export
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Data export feature coming soon'),
                  ),
                );
              },
              icon: const Icon(Icons.download),
            ),
            
            const SizedBox(height: 8),
            
            AccessibleButton(
              text: 'Delete All Data',
              onPressed: () => _showDeleteConfirmation(),
              icon: const Icon(Icons.delete_forever),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade100,
                foregroundColor: Colors.red.shade800,
              ),
            ),
            
            const SizedBox(height: 16),
            
            if (AuthService().isSignedIn)
              AccessibleButton(
                text: 'Sign Out',
                onPressed: () => _signOut(),
                icon: const Icon(Icons.logout),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _signOut() async {
    await AuthService().signOut();
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const AuthScreen()),
        (route) => false,
      );
    }
  }

  void _showDeleteConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const AccessibleText('Delete All Data?'),
        content: const AccessibleText(
          'This will permanently delete all your period tracking data. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const AccessibleText('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Implement data deletion
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Data deletion feature coming soon'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const AccessibleText('Delete'),
          ),
        ],
      ),
    );
  }
}