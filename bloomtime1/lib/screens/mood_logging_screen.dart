import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../services/tts_service.dart';
import '../widgets/autism_friendly_button.dart';
import '../models/cycle_entry.dart';

class MoodLoggingScreen extends StatefulWidget {
  final DateTime selectedDate;
  
  const MoodLoggingScreen({super.key, required this.selectedDate});

  @override
  State<MoodLoggingScreen> createState() => _MoodLoggingScreenState();
}

class _MoodLoggingScreenState extends State<MoodLoggingScreen> {
  final TTSService _ttsService = TTSService();
  
  Mood? _selectedMood;
  FlowIntensity? _selectedFlow;
  final Set<Symptom> _selectedSymptoms = {};
  int _energyLevel = 3;
  int _painLevel = 0;
  final Set<String> _selectedCravings = {};
  final TextEditingController _notesController = TextEditingController();

  final List<String> _cravingOptions = [
    'Sweet', 'Salty', 'Chocolate', 'Ice Cream', 'Pizza', 'Fruit', 'Spicy', 'Comfort Food'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Daily Check-in'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.primaryColor,
        elevation: 0,
      ),
      body:  ScrollConfiguration(
  behavior: const ScrollBehavior().copyWith(overscroll: false),
          child:SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDateHeader(),
            const SizedBox(height: 20),
            _buildMoodSection(),
            const SizedBox(height: 20),
            _buildFlowSection(),
            const SizedBox(height: 20),
            _buildEnergySection(),
            const SizedBox(height: 20),
            _buildPainSection(),
            const SizedBox(height: 20),
            _buildSymptomsSection(),
            const SizedBox(height: 20),
            _buildCravingsSection(),
            const SizedBox(height: 20),
            _buildNotesSection(),
            const SizedBox(height: 32),
            _buildSaveButton(),
          ],
        ),
      ),)
    );
  }

  Widget _buildDateHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryColor.withOpacity(0.1), AppTheme.secondaryColor.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_today, color: AppTheme.primaryColor, size: 24),
          const SizedBox(width: 12),
          Text(
            '${widget.selectedDate.day}/${widget.selectedDate.month}/${widget.selectedDate.year}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoodSection() {
    return _buildSection(
      title: 'How are you feeling?',
      icon: Icons.sentiment_satisfied,
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: Mood.values.map((mood) => _buildMoodChip(mood)).toList(),
      ),
    );
  }

  Widget _buildMoodChip(Mood mood) {
    final isSelected = _selectedMood == mood;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMood = isSelected ? null : mood;
        });
        _ttsService.speak('Selected ${_getMoodText(mood)}');
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? _getMoodColor(mood) : AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? _getMoodColor(mood) : AppTheme.borderColor,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getMoodIcon(mood),
              color: isSelected ? Colors.white : _getMoodColor(mood),
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              _getMoodText(mood),
              style: TextStyle(
                color: isSelected ? Colors.white : _getMoodColor(mood),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlowSection() {
    return _buildSection(
      title: 'Period Flow',
      icon: Icons.water_drop,
      child: Row(
        children: FlowIntensity.values.map((flow) {
          final isSelected = _selectedFlow == flow;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedFlow = isSelected ? null : flow;
                  });
                  _ttsService.speak('Selected ${_getFlowText(flow)} flow');
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? _getFlowColor(flow) : AppTheme.cardColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? _getFlowColor(flow) : AppTheme.borderColor,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        _getFlowIcon(flow),
                        color: isSelected ? Colors.white : _getFlowColor(flow),
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _getFlowText(flow),
                        style: TextStyle(
                          color: isSelected ? Colors.white : _getFlowColor(flow),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEnergySection() {
    return _buildSection(
      title: 'Energy Level',
      icon: Icons.battery_charging_full,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Low', style: TextStyle(color: AppTheme.textMedium)),
              Text('$_energyLevel/5', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
              const Text('High', style: TextStyle(color: AppTheme.textMedium)),
            ],
          ),
          const SizedBox(height: 8),
          Slider(
            value: _energyLevel.toDouble(),
            min: 1,
            max: 5,
            divisions: 4,
            activeColor: AppTheme.primaryColor,
            onChanged: (value) {
              setState(() {
                _energyLevel = value.round();
              });
              _ttsService.speak('Energy level $_energyLevel out of 5');
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(5, (index) {
              final level = index + 1;
              return Icon(
                Icons.battery_charging_full,
                color: level <= _energyLevel ? Colors.green : AppTheme.borderColor,
                size: 20,
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildPainSection() {
    return _buildSection(
      title: 'Pain Level',
      icon: Icons.healing,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('None', style: TextStyle(color: AppTheme.textMedium)),
              Text('$_painLevel/5', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
              const Text('Severe', style: TextStyle(color: AppTheme.textMedium)),
            ],
          ),
          const SizedBox(height: 8),
          Slider(
            value: _painLevel.toDouble(),
            min: 0,
            max: 5,
            divisions: 5,
            activeColor: Colors.red,
            onChanged: (value) {
              setState(() {
                _painLevel = value.round();
              });
              _ttsService.speak('Pain level $_painLevel out of 5');
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(6, (index) {
              return Icon(
                Icons.circle,
                color: index <= _painLevel ? Colors.red : AppTheme.borderColor,
                size: 16,
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSymptomsSection() {
    return _buildSection(
      title: 'Symptoms',
      icon: Icons.medical_services,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: Symptom.values.map((symptom) => _buildSymptomChip(symptom)).toList(),
      ),
    );
  }

  Widget _buildSymptomChip(Symptom symptom) {
    final isSelected = _selectedSymptoms.contains(symptom);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedSymptoms.remove(symptom);
          } else {
            _selectedSymptoms.add(symptom);
          }
        });
        _ttsService.speak('${isSelected ? 'Removed' : 'Added'} ${_getSymptomText(symptom)}');
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange : AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.orange : AppTheme.borderColor,
            width: 2,
          ),
        ),
        child: Text(
          _getSymptomText(symptom),
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.orange,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildCravingsSection() {
    return _buildSection(
      title: 'Cravings',
      icon: Icons.restaurant,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: _cravingOptions.map((craving) => _buildCravingChip(craving)).toList(),
      ),
    );
  }

  Widget _buildCravingChip(String craving) {
    final isSelected = _selectedCravings.contains(craving);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedCravings.remove(craving);
          } else {
            _selectedCravings.add(craving);
          }
        });
        _ttsService.speak('${isSelected ? 'Removed' : 'Added'} $craving craving');
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.purple : AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.purple : AppTheme.borderColor,
            width: 2,
          ),
        ),
        child: Text(
          craving,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.purple,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildNotesSection() {
    return _buildSection(
      title: 'Notes',
      icon: Icons.note,
      child: TextField(
        controller: _notesController,
        maxLines: 3,
        decoration: InputDecoration(
          hintText: 'How are you feeling today? Any thoughts?',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppTheme.borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppTheme.primaryColor),
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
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
          child,
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: AutismFriendlyButton(
        text: 'Save Entry',
        onPressed: _saveEntry,
        icon: Icons.save,
        isLarge: true,
      ),
    );
  }

  void _saveEntry() {
    // Create entry object and save
    final entry = CycleEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: 'user1',
      date: widget.selectedDate,
      mood: _selectedMood,
      flowIntensity: _selectedFlow,
      symptoms: _selectedSymptoms.toList(),
      notes: _notesController.text.isNotEmpty ? _notesController.text : null,
      createdAt: DateTime.now(),
    );
    
    _ttsService.speak('Entry saved successfully');
    _showAnalysisDialog(entry);
  }

  void _showAnalysisDialog(CycleEntry entry) {
    final analysis = _generatePersonalizedAnalysis(entry);
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Row(
          children: [
            Icon(Icons.psychology, color: AppTheme.primaryColor, size: 28),
            SizedBox(width: 12),
            Text(
              'Your Daily Insights',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '📊 Today\'s Summary:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      analysis['summary'],
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                '💡 Personalized Tips:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 12),
              ...analysis['tips'].map<Widget>((tip) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: tip['color'].withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(tip['icon'], color: tip['color'], size: 16),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tip['title'],
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            tip['description'],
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
              )),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text(
              'Got it!',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _generatePersonalizedAnalysis(CycleEntry entry) {
    String summary = '';
    List<Map<String, dynamic>> tips = [];
    
    // Analyze mood
    if (entry.mood != null) {
      switch (entry.mood!) {
        case Mood.happy:
        case Mood.excited:
          summary += 'You\'re feeling positive today! ';
          tips.add({
            'icon': Icons.celebration,
            'color': Colors.green,
            'title': 'Keep the Good Vibes',
            'description': 'Do something you enjoy to maintain this positive energy.',
          });
          break;
        case Mood.sad:
        case Mood.anxious:
          summary += 'You\'re having a challenging day. ';
          tips.add({
            'icon': Icons.spa,
            'color': Colors.purple,
            'title': 'Self-Care Time',
            'description': 'Try deep breathing, a warm bath, or talking to someone you trust.',
          });
          break;
        case Mood.calm:
          summary += 'You\'re feeling balanced today. ';
          break;
        case Mood.irritated:
          summary += 'You\'re feeling a bit irritated. ';
          tips.add({
            'icon': Icons.self_improvement,
            'color': Colors.orange,
            'title': 'Gentle Movement',
            'description': 'Light stretching or a short walk might help ease tension.',
          });
          break;
      }
    }
    
    // Analyze pain level
    if (_painLevel > 3) {
      summary += 'You\'re experiencing significant discomfort. ';
      tips.add({
        'icon': Icons.local_fire_department,
        'color': Colors.red,
        'title': 'Pain Management',
        'description': 'Use a heating pad, try gentle massage, or consider talking to a trusted adult about pain relief options.',
      });
    } else if (_painLevel > 0) {
      summary += 'You have some mild discomfort. ';
      tips.add({
        'icon': Icons.healing,
        'color': Colors.orange,
        'title': 'Comfort Measures',
        'description': 'Stay hydrated and try gentle stretches to ease any discomfort.',
      });
    }
    
    // Analyze energy level
    if (_energyLevel < 3) {
      summary += 'Your energy is low today. ';
      tips.add({
        'icon': Icons.bedtime,
        'color': Colors.indigo,
        'title': 'Rest & Recharge',
        'description': 'Make sure to get extra rest and eat nutritious foods to boost your energy.',
      });
    }
    
    // Analyze flow
    if (entry.flowIntensity == FlowIntensity.heavy) {
      tips.add({
        'icon': Icons.water_drop,
        'color': Colors.blue,
        'title': 'Heavy Flow Care',
        'description': 'Stay extra hydrated and consider iron-rich foods like spinach or lean meat.',
      });
    }
    
    // Analyze symptoms
    if (entry.symptoms.contains(Symptom.cramps)) {
      tips.add({
        'icon': Icons.local_fire_department,
        'color': Colors.red,
        'title': 'Cramp Relief',
        'description': 'Heat therapy and gentle movement can help ease cramps.',
      });
    }
    
    if (entry.symptoms.contains(Symptom.fatigue)) {
      tips.add({
        'icon': Icons.battery_charging_full,
        'color': Colors.green,
        'title': 'Energy Boost',
        'description': 'Take short breaks, stay hydrated, and don\'t push yourself too hard.',
      });
    }
    
    // Default summary if empty
    if (summary.isEmpty) {
      summary = 'Thanks for tracking your day! ';
    }
    
    // Add general wellness tip
    tips.add({
      'icon': Icons.favorite,
      'color': AppTheme.primaryColor,
      'title': 'Remember',
      'description': 'Every day is different, and that\'s completely normal. You\'re doing great!',
    });
    
    return {
      'summary': summary + 'Keep tracking to understand your patterns better.',
      'tips': tips,
    };
  }

  // Helper methods
  String _getMoodText(Mood mood) {
    switch (mood) {
      case Mood.happy: return 'Happy';
      case Mood.sad: return 'Sad';
      case Mood.anxious: return 'Anxious';
      case Mood.calm: return 'Calm';
      case Mood.irritated: return 'Irritated';
      case Mood.excited: return 'Excited';
    }
  }

  IconData _getMoodIcon(Mood mood) {
    switch (mood) {
      case Mood.happy: return Icons.sentiment_very_satisfied;
      case Mood.sad: return Icons.sentiment_very_dissatisfied;
      case Mood.anxious: return Icons.sentiment_neutral;
      case Mood.calm: return Icons.sentiment_satisfied;
      case Mood.irritated: return Icons.sentiment_dissatisfied;
      case Mood.excited: return Icons.sentiment_very_satisfied;
    }
  }

  Color _getMoodColor(Mood mood) {
    switch (mood) {
      case Mood.happy: return Colors.green;
      case Mood.sad: return Colors.blue;
      case Mood.anxious: return Colors.orange;
      case Mood.calm: return Colors.teal;
      case Mood.irritated: return Colors.red;
      case Mood.excited: return Colors.purple;
    }
  }

  String _getFlowText(FlowIntensity flow) {
    switch (flow) {
      case FlowIntensity.light: return 'Light';
      case FlowIntensity.medium: return 'Medium';
      case FlowIntensity.heavy: return 'Heavy';
    }
  }

  IconData _getFlowIcon(FlowIntensity flow) {
    switch (flow) {
      case FlowIntensity.light: return Icons.water_drop_outlined;
      case FlowIntensity.medium: return Icons.water_drop;
      case FlowIntensity.heavy: return Icons.opacity;
    }
  }

  Color _getFlowColor(FlowIntensity flow) {
    switch (flow) {
      case FlowIntensity.light: return Colors.pink.shade300;
      case FlowIntensity.medium: return Colors.red.shade400;
      case FlowIntensity.heavy: return Colors.red.shade700;
    }
  }

  String _getSymptomText(Symptom symptom) {
    switch (symptom) {
      case Symptom.cramps: return 'Cramps';
      case Symptom.headache: return 'Headache';
      case Symptom.bloating: return 'Bloating';
      case Symptom.backache: return 'Backache';
      case Symptom.fatigue: return 'Fatigue';
      case Symptom.nausea: return 'Nausea';
    }
  }
}