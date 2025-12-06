import 'package:flutter/material.dart';
import '../widgets/period_calendar.dart';
import '../widgets/autism_friendly_button.dart';
import '../models/cycle_entry.dart';
import '../utils/app_theme.dart';
import '../services/tts_service.dart';
import 'mood_logging_screen.dart';
import 'cycle_analysis_screen.dart';
import '../widgets/circular_analysis.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime? _selectedDay;
  List<CycleEntry> _entries = [];

  @override
  void initState() {
    super.initState();
    _loadSampleData();
  }

  void _loadSampleData() {
    // Sample data for demonstration
    final now = DateTime.now();
    _entries = [
      CycleEntry(
        id: '1',
        userId: 'user1',
        date: now.subtract(const Duration(days: 3)),
        flowIntensity: FlowIntensity.medium,
        symptoms: [Symptom.cramps],
        mood: Mood.calm,
        createdAt: now,
      ),
      CycleEntry(
        id: '2',
        userId: 'user1',
        date: now.subtract(const Duration(days: 2)),
        flowIntensity: FlowIntensity.heavy,
        symptoms: [Symptom.cramps, Symptom.fatigue],
        mood: Mood.sad,
        createdAt: now,
      ),
    ];
  }

  void _onDaySelected(DateTime selectedDay) {
    setState(() {
      _selectedDay = selectedDay;
    });
    TTSService().speak('Selected ${selectedDay.day} ${_getMonthName(selectedDay.month)}');
  }

  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }

  CycleEntry? _getEntryForDay(DateTime day) {
    return _entries.firstWhere(
      (entry) => 
        entry.date.year == day.year &&
        entry.date.month == day.month &&
        entry.date.day == day.day,
      orElse: () => CycleEntry(
        id: '',
        userId: '',
        date: day,
        createdAt: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Calendar'),
        backgroundColor: AppTheme.backgroundColor,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              
               child: ScrollConfiguration(
  behavior: const ScrollBehavior().copyWith(overscroll: false),
          child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    PeriodCalendar(
                      entries: _entries,
                      onDaySelected: _onDaySelected,
                      selectedDay: _selectedDay,
                    ),
                    if (_selectedDay != null) ...[
                      const SizedBox(height: 24),
                      _buildDayDetails(),
                      const SizedBox(height: 24),
                      _buildCircularAnalysis(),
                    ],
                  ],
                ),
              ),
            )),
            _buildBottomActions(),
          ],
        ),
      ),
    );
  }

  Widget _buildDayDetails() {
    if (_selectedDay == null) return const SizedBox.shrink();

    final entry = _getEntryForDay(_selectedDay!);
    final hasData = entry!.id.isNotEmpty;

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
          Text(
            '${_selectedDay!.day} ${_getMonthName(_selectedDay!.month)} ${_selectedDay!.year}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 16),
          if (hasData) ...[
            _buildVisualIndicators(entry!),
            const SizedBox(height: 16),
            if (entry.flowIntensity != null) ...[
              _buildDetailRowWithIcon('Flow', _getFlowText(entry.flowIntensity!), _getFlowIcon(entry.flowIntensity!), _getFlowColor(entry.flowIntensity!)),
              const SizedBox(height: 8),
            ],
            if (entry.mood != null) ...[
              _buildDetailRowWithIcon('Mood', _getMoodText(entry.mood!), _getMoodIcon(entry.mood!), _getMoodColor(entry.mood!)),
              const SizedBox(height: 8),
            ],
            if (entry.symptoms.isNotEmpty) ...[
              _buildDetailRowWithIcon('Symptoms', entry.symptoms.map(_getSymptomText).join(', '), Icons.healing, Colors.orange),
              const SizedBox(height: 8),
            ],
            if (entry.notes != null && entry.notes!.isNotEmpty) ...[
              _buildDetailRow('Notes', entry.notes!),
            ],
          ] else ...[
            const Text(
              'No data recorded for this day',
              style: TextStyle(
                color: AppTheme.textMedium,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 16),
            _buildQuickLogButtons(),
          ],
        ],
      ),
    );
  }

  Widget _buildVisualIndicators(CycleEntry entry) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          if (entry.flowIntensity != null)
            _buildIndicatorIcon(_getFlowIcon(entry.flowIntensity!), _getFlowColor(entry.flowIntensity!), 'Flow'),
          if (entry.mood != null)
            _buildIndicatorIcon(_getMoodIcon(entry.mood!), _getMoodColor(entry.mood!), 'Mood'),
          if (entry.symptoms.contains(Symptom.cramps))
            _buildIndicatorIcon(Icons.healing, Colors.red, 'Pain'),
          _buildIndicatorIcon(Icons.battery_3_bar, Colors.green, 'Energy'),
          _buildIndicatorIcon(Icons.restaurant, Colors.orange, 'Cravings'),
        ],
      ),
    );
  }

  Widget _buildIndicatorIcon(IconData icon, Color color, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppTheme.textLight,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            '$label:',
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: AppTheme.primaryColor,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: AppTheme.textMedium),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRowWithIcon(String label, String value, IconData icon, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        SizedBox(
          width: 60,
          child: Text(
            '$label:',
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: AppTheme.primaryColor,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: AppTheme.textMedium),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickLogButtons() {
    return Column(
      children: [
        const Text(
          'Quick Log:',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildQuickLogChip('😊 Happy', Colors.green),
            _buildQuickLogChip('😢 Sad', Colors.blue),
            _buildQuickLogChip('😰 Anxious', Colors.orange),
            _buildQuickLogChip('🩸 Light Flow', Colors.pink),
            _buildQuickLogChip('🩸 Heavy Flow', Colors.red),
            _buildQuickLogChip('😣 Cramps', Colors.purple),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickLogChip(String label, Color color) {
    return GestureDetector(
      onTap: () {
        TTSService().speak('Logged $label');
        // Add logging logic here
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: AutismFriendlyButton(
              text: 'Add Entry',
              onPressed: () {
                _showAddEntryDialog();
              },
              icon: Icons.add,
              isLarge: true,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: AutismFriendlyButton(
              text: 'View Stats',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CycleAnalysisScreen(entries: _entries),
                  ),
                );
              },
              icon: Icons.bar_chart,
              isPrimary: false,
              isLarge: true,
            ),
          ),
        ],
      ),
    );
  }

  void _showAddEntryDialog() {
    final dateToLog = _selectedDay ?? DateTime.now();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MoodLoggingScreen(selectedDate: dateToLog),
      ),
    );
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

  String _getMoodText(Mood mood) {
    switch (mood) {
      case Mood.happy:
        return 'Happy';
      case Mood.sad:
        return 'Sad';
      case Mood.anxious:
        return 'Anxious';
      case Mood.calm:
        return 'Calm';
      case Mood.irritated:
        return 'Irritated';
      case Mood.excited:
        return 'Excited';
    }
  }

  String _getSymptomText(Symptom symptom) {
    switch (symptom) {
      case Symptom.cramps:
        return 'Cramps';
      case Symptom.headache:
        return 'Headache';
      case Symptom.bloating:
        return 'Bloating';
      case Symptom.backache:
        return 'Backache';
      case Symptom.fatigue:
        return 'Fatigue';
      case Symptom.nausea:
        return 'Nausea';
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

  IconData _getMoodIcon(Mood mood) {
    switch (mood) {
      case Mood.happy:
        return Icons.sentiment_very_satisfied;
      case Mood.sad:
        return Icons.sentiment_very_dissatisfied;
      case Mood.anxious:
        return Icons.sentiment_neutral;
      case Mood.calm:
        return Icons.sentiment_satisfied;
      case Mood.irritated:
        return Icons.sentiment_dissatisfied;
      case Mood.excited:
        return Icons.sentiment_very_satisfied;
    }
  }

  Color _getMoodColor(Mood mood) {
    switch (mood) {
      case Mood.happy:
        return Colors.green;
      case Mood.sad:
        return Colors.blue;
      case Mood.anxious:
        return Colors.orange;
      case Mood.calm:
        return Colors.teal;
      case Mood.irritated:
        return Colors.red;
      case Mood.excited:
        return Colors.purple;
    }
  }

  Widget _buildCircularAnalysis() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Today\'s Wellness',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: CircularAnalysis(
                title: 'Mood',
                percentage: 75,
                color: Colors.green,
                guidance: 'Feeling good today!',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CircularAnalysis(
                title: 'Energy',
                percentage: 60,
                color: Colors.orange,
                guidance: 'Take some rest',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CircularAnalysis(
                title: 'Comfort',
                percentage: 85,
                color: Colors.blue,
                guidance: 'You\'re doing great',
              ),
            ),
          ],
        ),
      ],
    );
  }
}