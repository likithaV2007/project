import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/period_entry.dart';
import '../services/database_service.dart';
import '../widgets/period_entry_dialog.dart';
import '../widgets/flow_indicator.dart';
import '../screens/settings_screen.dart';
import '../screens/education_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  Map<DateTime, PeriodEntry> _entries = {};

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    final entries = await DatabaseService.instance.getAllEntries();
    setState(() {
      _entries = {
        for (var entry in entries)
          DateTime(entry.date.year, entry.date.month, entry.date.day): entry
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BloomTime'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildCalendar(),
          const Divider(),
          _buildSelectedDayInfo(),
          const Spacer(),
          _buildQuickActions(),
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    return TableCalendar<PeriodEntry>(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: _focusedDay,
      calendarFormat: _calendarFormat,
      selectedDayPredicate: (day) {
        return isSameDay(_selectedDay, day);
      },
      eventLoader: (day) {
        final normalizedDay = DateTime(day.year, day.month, day.day);
        final entry = _entries[normalizedDay];
        return entry != null ? [entry] : [];
      },
      startingDayOfWeek: StartingDayOfWeek.monday,
      calendarStyle: CalendarStyle(
        outsideDaysVisible: false,
        weekendTextStyle: TextStyle(color: Colors.grey.shade600),
        holidayTextStyle: TextStyle(color: Colors.grey.shade600),
        markerDecoration: const BoxDecoration(
          color: Colors.pink,
          shape: BoxShape.circle,
        ),
      ),
      onDaySelected: (selectedDay, focusedDay) {
        setState(() {
          _selectedDay = selectedDay;
          _focusedDay = focusedDay;
        });
      },
      onFormatChanged: (format) {
        setState(() {
          _calendarFormat = format;
        });
      },
      calendarBuilders: CalendarBuilders(
        markerBuilder: (context, day, events) {
          if (events.isNotEmpty) {
            final entry = events.first;
            return Positioned(
              bottom: 1,
              child: FlowIndicator(flow: entry.flow, size: 8),
            );
          }
          return null;
        },
      ),
    );
  }

  Widget _buildSelectedDayInfo() {
    if (_selectedDay == null) return const SizedBox.shrink();

    final normalizedDay = DateTime(_selectedDay!.year, _selectedDay!.month, _selectedDay!.day);
    final entry = _entries[normalizedDay];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selected: ${_selectedDay!.day}/${_selectedDay!.month}/${_selectedDay!.year}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              if (entry != null) ...[
                Row(
                  children: [
                    const Text('Flow: '),
                    FlowIndicator(flow: entry.flow, size: 16),
                    const SizedBox(width: 8),
                    Text(_getFlowText(entry.flow)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('Pain: '),
                    Icon(_getPainIcon(entry.pain), size: 16),
                    const SizedBox(width: 8),
                    Text(_getPainText(entry.pain)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('Mood: '),
                    Icon(_getMoodIcon(entry.mood), size: 16),
                    const SizedBox(width: 8),
                    Text(_getMoodText(entry.mood)),
                  ],
                ),
                if (entry.notes?.isNotEmpty == true) ...[
                  const SizedBox(height: 8),
                  Text('Notes: ${entry.notes}'),
                ],
              ] else ...[
                const Text('No entry for this day'),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        alignment: WrapAlignment.spaceEvenly,
        spacing: 8,
        runSpacing: 8,
        children: [
          ElevatedButton.icon(
            onPressed: () => _showEntryDialog(),
            icon: const Icon(Icons.add),
            label: const Text('Add Entry'),
          ),
          ElevatedButton.icon(
            onPressed: () => _showPeriodStartDialog(),
            icon: const Icon(Icons.play_arrow),
            label: const Text('Period Started'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const EducationScreen(),
                ),
              );
            },
            icon: const Icon(Icons.school),
            label: const Text('Learn'),
          ),
        ],
      ),
    );
  }

  void _showEntryDialog() {
    if (_selectedDay == null) return;

    final normalizedDay = DateTime(_selectedDay!.year, _selectedDay!.month, _selectedDay!.day);
    final existingEntry = _entries[normalizedDay];

    showDialog(
      context: context,
      builder: (context) => PeriodEntryDialog(
        date: _selectedDay!,
        existingEntry: existingEntry,
        onSave: (entry) async {
          if (existingEntry != null) {
            await DatabaseService.instance.updateEntry(entry.copyWith(id: existingEntry.id));
          } else {
            await DatabaseService.instance.createEntry(entry);
          }
          _loadEntries();
        },
      ),
    );
  }

  void _showPeriodStartDialog() {
    final today = DateTime.now();
    final entry = PeriodEntry(
      date: today,
      flow: FlowLevel.light,
      pain: PainLevel.none,
      mood: MoodLevel.neutral,
    );

    showDialog(
      context: context,
      builder: (context) => PeriodEntryDialog(
        date: today,
        existingEntry: entry,
        onSave: (entry) async {
          await DatabaseService.instance.createEntry(entry);
          setState(() {
            _selectedDay = today;
            _focusedDay = today;
          });
          _loadEntries();
        },
      ),
    );
  }

  String _getFlowText(FlowLevel flow) {
    switch (flow) {
      case FlowLevel.none: return 'None';
      case FlowLevel.light: return 'Light';
      case FlowLevel.medium: return 'Medium';
      case FlowLevel.heavy: return 'Heavy';
    }
  }

  IconData _getPainIcon(PainLevel pain) {
    switch (pain) {
      case PainLevel.none: return Icons.sentiment_very_satisfied;
      case PainLevel.mild: return Icons.sentiment_neutral;
      case PainLevel.medium: return Icons.sentiment_dissatisfied;
      case PainLevel.severe: return Icons.sentiment_very_dissatisfied;
    }
  }

  String _getPainText(PainLevel pain) {
    switch (pain) {
      case PainLevel.none: return 'No pain';
      case PainLevel.mild: return 'Mild';
      case PainLevel.medium: return 'Medium';
      case PainLevel.severe: return 'Severe';
    }
  }

  IconData _getMoodIcon(MoodLevel mood) {
    switch (mood) {
      case MoodLevel.happy: return Icons.sentiment_very_satisfied;
      case MoodLevel.neutral: return Icons.sentiment_neutral;
      case MoodLevel.sad: return Icons.sentiment_dissatisfied;
      case MoodLevel.angry: return Icons.sentiment_very_dissatisfied;
    }
  }

  String _getMoodText(MoodLevel mood) {
    switch (mood) {
      case MoodLevel.happy: return 'Happy';
      case MoodLevel.neutral: return 'Neutral';
      case MoodLevel.sad: return 'Sad';
      case MoodLevel.angry: return 'Angry';
    }
  }
}

extension PeriodEntryExtension on PeriodEntry {
  PeriodEntry copyWith({
    int? id,
    DateTime? date,
    FlowLevel? flow,
    PainLevel? pain,
    MoodLevel? mood,
    String? notes,
    DateTime? createdAt,
  }) {
    return PeriodEntry(
      id: id ?? this.id,
      date: date ?? this.date,
      flow: flow ?? this.flow,
      pain: pain ?? this.pain,
      mood: mood ?? this.mood,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}