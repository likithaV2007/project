import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_theme.dart';
import '../widgets/autism_friendly_button.dart';
import '../services/tts_service.dart';
import '../models/cycle_entry.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InitialSetupScreen extends StatefulWidget {
  const InitialSetupScreen({super.key});

  @override
  State<InitialSetupScreen> createState() => _InitialSetupScreenState();
}

class _InitialSetupScreenState extends State<InitialSetupScreen> {
  final TTSService _ttsService = TTSService();
  DateTime? _lastPeriodDate;
  int _periodDuration = 5;
  FlowIntensity? _flowIntensity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Setup Your Cycle'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.primaryColor,
      ),
      body: ScrollConfiguration(
        behavior: const ScrollBehavior().copyWith(overscroll: false),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWelcomeCard(),
              const SizedBox(height: 24),
              _buildLastPeriodSection(),
              const SizedBox(height: 24),
              _buildDurationSection(),
              const SizedBox(height: 24),
              _buildFlowSection(),
              const SizedBox(height: 32),
              _buildSaveButton(),
            ],
          ),
        ),
      ),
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
          const Icon(Icons.local_florist, color: AppTheme.primaryColor, size: 56).animate().scale(delay: 200.ms).then().shimmer(duration: 1200.ms),
          const SizedBox(height: 16),
          const Text(
            'Welcome to BloomTime! 🌸',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Let\'s set up your cycle tracking to give you the best experience',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: AppTheme.textMedium),
          ),
        ],
      ),
    );
  }

  Widget _buildLastPeriodSection() {
    return _buildSection(
      title: 'When was your last period?',
      icon: Icons.calendar_today,
      child: Column(
        children: [
          GestureDetector(
            onTap: _selectLastPeriodDate,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.primaryColor, width: 2),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today, color: AppTheme.primaryColor),
                  const SizedBox(width: 12),
                  Text(
                    _lastPeriodDate != null
                        ? '${_lastPeriodDate!.day}/${_lastPeriodDate!.month}/${_lastPeriodDate!.year}'
                        : 'Select date',
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDurationSection() {
    return _buildSection(
      title: 'How many days did it last?',
      icon: Icons.timer,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Duration:', style: TextStyle(fontSize: 16, color: AppTheme.textMedium)),
              Text('$_periodDuration days', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
            ],
          ),
          const SizedBox(height: 16),
          Slider(
            value: _periodDuration.toDouble(),
            min: 3,
            max: 10,
            divisions: 7,
            activeColor: AppTheme.primaryColor,
            onChanged: (value) {
              setState(() {
                _periodDuration = value.round();
              });
              _ttsService.speak('$_periodDuration days');
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(8, (index) {
              final day = index + 3;
              return Text(
                '$day',
                style: TextStyle(
                  fontSize: 12,
                  color: day == _periodDuration ? AppTheme.primaryColor : AppTheme.textLight,
                  fontWeight: day == _periodDuration ? FontWeight.bold : FontWeight.normal,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildFlowSection() {
    return _buildSection(
      title: 'How was your flow?',
      icon: Icons.water_drop,
      child: Row(
        children: FlowIntensity.values.map((flow) {
          final isSelected = _flowIntensity == flow;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _flowIntensity = flow;
                  });
                  _ttsService.speak('${_getFlowText(flow)} flow selected');
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: isSelected ? _getFlowColor(flow) : AppTheme.cardColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _getFlowColor(flow),
                      width: 2,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        _getFlowIcon(flow),
                        color: isSelected ? Colors.white : _getFlowColor(flow),
                        size: 32,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _getFlowText(flow),
                        style: TextStyle(
                          color: isSelected ? Colors.white : _getFlowColor(flow),
                          fontWeight: FontWeight.w600,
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

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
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
          child,
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    final isComplete = _lastPeriodDate != null && _flowIntensity != null;
    
    return AutismFriendlyButton(
      text: 'Save & Continue',
      onPressed: isComplete ? _saveSetup : () => _ttsService.speak('Please complete all fields'),
      icon: Icons.save,
      isLarge: true,
    );
  }

  void _selectLastPeriodDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 7)),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now(),
    );
    
    if (date != null) {
      setState(() {
        _lastPeriodDate = date;
      });
      _ttsService.speak('Last period date selected');
    }
  }

  void _saveSetup() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lastPeriodDate', _lastPeriodDate!.toIso8601String());
    await prefs.setInt('periodDuration', _periodDuration);
    await prefs.setString('flowIntensity', _flowIntensity!.name);
    await prefs.setBool('setupComplete', true);
    
    _ttsService.speak('Setup complete! Welcome to BloomTime');
    
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  String _getFlowText(FlowIntensity flow) {
    switch (flow) {
      case FlowIntensity.light:
        return 'Light';
      case FlowIntensity.medium:
        return 'Medium';
      case FlowIntensity.heavy:
        return 'Heavy';
    }
  }

  IconData _getFlowIcon(FlowIntensity flow) {
    switch (flow) {
      case FlowIntensity.light:
        return Icons.water_drop_outlined;
      case FlowIntensity.medium:
        return Icons.water_drop;
      case FlowIntensity.heavy:
        return Icons.opacity;
    }
  }

  Color _getFlowColor(FlowIntensity flow) {
    switch (flow) {
      case FlowIntensity.light:
        return Colors.pink.shade300;
      case FlowIntensity.medium:
        return Colors.red.shade400;
      case FlowIntensity.heavy:
        return Colors.red.shade700;
    }
  }
}