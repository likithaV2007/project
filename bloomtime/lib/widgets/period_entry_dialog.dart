import 'package:flutter/material.dart';
import '../models/period_entry.dart';
import '../widgets/flow_indicator.dart';

class PeriodEntryDialog extends StatefulWidget {
  final DateTime date;
  final PeriodEntry? existingEntry;
  final Function(PeriodEntry) onSave;

  const PeriodEntryDialog({
    super.key,
    required this.date,
    this.existingEntry,
    required this.onSave,
  });

  @override
  State<PeriodEntryDialog> createState() => _PeriodEntryDialogState();
}

class _PeriodEntryDialogState extends State<PeriodEntryDialog> {
  late FlowLevel _selectedFlow;
  late PainLevel _selectedPain;
  late MoodLevel _selectedMood;
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedFlow = widget.existingEntry?.flow ?? FlowLevel.none;
    _selectedPain = widget.existingEntry?.pain ?? PainLevel.none;
    _selectedMood = widget.existingEntry?.mood ?? MoodLevel.neutral;
    _notesController.text = widget.existingEntry?.notes ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Track Your Day',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              '${widget.date.day}/${widget.date.month}/${widget.date.year}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            
            _buildFlowSection(),
            const SizedBox(height: 20),
            
            _buildPainSection(),
            const SizedBox(height: 20),
            
            _buildMoodSection(),
            const SizedBox(height: 20),
            
            _buildNotesSection(),
            const SizedBox(height: 24),
            
            _buildButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildFlowSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Flow Level',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: FlowLevel.values.map((flow) {
            final isSelected = _selectedFlow == flow;
            return FilterChip(
              selected: isSelected,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FlowIndicator(flow: flow, size: 16),
                  const SizedBox(width: 8),
                  Text(_getFlowText(flow)),
                ],
              ),
              onSelected: (selected) {
                setState(() {
                  _selectedFlow = flow;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPainSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pain Level',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: PainLevel.values.map((pain) {
            final isSelected = _selectedPain == pain;
            return FilterChip(
              selected: isSelected,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(_getPainIcon(pain), size: 16),
                  const SizedBox(width: 8),
                  Text(_getPainText(pain)),
                ],
              ),
              onSelected: (selected) {
                setState(() {
                  _selectedPain = pain;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildMoodSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mood',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: MoodLevel.values.map((mood) {
            final isSelected = _selectedMood == mood;
            return FilterChip(
              selected: isSelected,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(_getMoodIcon(mood), size: 16),
                  const SizedBox(width: 8),
                  Text(_getMoodText(mood)),
                ],
              ),
              onSelected: (selected) {
                setState(() {
                  _selectedMood = mood;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildNotesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Notes (Optional)',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _notesController,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'How are you feeling today?',
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }

  Widget _buildButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: _saveEntry,
          child: const Text('Save'),
        ),
      ],
    );
  }

  void _saveEntry() {
    final entry = PeriodEntry(
      date: widget.date,
      flow: _selectedFlow,
      pain: _selectedPain,
      mood: _selectedMood,
      notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
    );
    
    widget.onSave(entry);
    Navigator.of(context).pop();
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