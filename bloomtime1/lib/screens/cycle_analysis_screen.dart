import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../utils/app_theme.dart';
import '../models/cycle_entry.dart';
import '../widgets/autism_friendly_button.dart';

class CycleAnalysisScreen extends StatefulWidget {
  final List<CycleEntry> entries;

  const CycleAnalysisScreen({super.key, required this.entries});

  @override
  State<CycleAnalysisScreen> createState() => _CycleAnalysisScreenState();
}

class _CycleAnalysisScreenState extends State<CycleAnalysisScreen> {
  bool _showMonthView = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Cycle Analysis'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.primaryColor,
      ),
      body: ScrollConfiguration(
        behavior: const ScrollBehavior().copyWith(overscroll: false),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildViewToggle(),
              const SizedBox(height: 20),
              _buildDailyCheckInChart(),
              const SizedBox(height: 20),
              _buildFlowChart(),
              const SizedBox(height: 20),
              _buildSymptomsChart(),
              const SizedBox(height: 20),
              _buildAnalysisPrescription(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildViewToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _showMonthView = true),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _showMonthView ? AppTheme.primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Month View',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: _showMonthView ? Colors.white : AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _showMonthView = false),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: !_showMonthView ? AppTheme.primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Year View',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: !_showMonthView ? Colors.white : AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyCheckInChart() {
    return _buildChartCard(
      title: 'Daily Check-in Analysis',
      icon: Icons.analytics,
      child: Column(
        children: [
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '${value.toInt()}',
                          style: const TextStyle(fontSize: 10, color: AppTheme.textLight),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: _getMoodSpots(),
                    isCurved: true,
                    color: Colors.green,
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.green.withOpacity(0.1),
                    ),
                  ),
                  LineChartBarData(
                    spots: _getEnergySpots(),
                    isCurved: true,
                    color: Colors.orange,
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                  ),
                  LineChartBarData(
                    spots: _getPainSpots(),
                    isCurved: true,
                    color: Colors.red,
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _buildCheckInLegend(),
          const SizedBox(height: 12),
          _buildCheckInNotes(),
        ],
      ),
    );
  }

  Widget _buildFlowChart() {
    return _buildChartCard(
      title: 'Flow Intensity',
      icon: Icons.water_drop,
      child: Column(
        children: [
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                gridData: const FlGridData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const labels = ['Light', 'Medium', 'Heavy'];
                        if (value.toInt() < labels.length) {
                          return Text(
                            labels[value.toInt()],
                            style: const TextStyle(fontSize: 10, color: AppTheme.textLight),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                barGroups: _getFlowBarGroups(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _buildFlowNotes(),
        ],
      ),
    );
  }

  Widget _buildSymptomsChart() {
    return _buildChartCard(
      title: 'Common Symptoms',
      icon: Icons.healing,
      child: SizedBox(
        height: 200,
        child: PieChart(
          PieChartData(
            sections: _getSymptomSections(),
            centerSpaceRadius: 40,
            sectionsSpace: 2,
          ),
        ),
      ),
    );
  }

  Widget _buildChartCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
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

  List<FlSpot> _getMoodSpots() {
    final moodValues = <double>[];
    final now = DateTime.now();
    
    for (int i = 0; i < (_showMonthView ? 30 : 12); i++) {
      final targetDate = _showMonthView 
          ? now.subtract(Duration(days: 30 - i))
          : DateTime(now.year, now.month - (12 - i));
      
      final entry = widget.entries.firstWhere(
        (e) => _showMonthView 
            ? e.date.day == targetDate.day && e.date.month == targetDate.month
            : e.date.month == targetDate.month,
        orElse: () => CycleEntry(id: '', userId: '', date: targetDate, createdAt: now),
      );
      
      double moodValue = 3.0; // Default neutral
      if (entry.mood != null) {
        switch (entry.mood!) {
          case Mood.happy:
            moodValue = 5.0;
            break;
          case Mood.excited:
            moodValue = 4.5;
            break;
          case Mood.calm:
            moodValue = 4.0;
            break;
          case Mood.anxious:
            moodValue = 2.0;
            break;
          case Mood.sad:
            moodValue = 1.5;
            break;
          case Mood.irritated:
            moodValue = 1.0;
            break;
        }
      }
      moodValues.add(moodValue);
    }
    
    return moodValues.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList();
  }

  List<BarChartGroupData> _getFlowBarGroups() {
    final flowCounts = [0, 0, 0]; // light, medium, heavy
    
    for (final entry in widget.entries) {
      if (entry.flowIntensity != null) {
        switch (entry.flowIntensity!) {
          case FlowIntensity.light:
            flowCounts[0]++;
            break;
          case FlowIntensity.medium:
            flowCounts[1]++;
            break;
          case FlowIntensity.heavy:
            flowCounts[2]++;
            break;
        }
      }
    }
    
    return flowCounts.asMap().entries.map((e) {
      return BarChartGroupData(
        x: e.key,
        barRods: [
          BarChartRodData(
            toY: e.value.toDouble(),
            color: _getFlowColor(e.key),
            width: 20,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      );
    }).toList();
  }

  List<PieChartSectionData> _getSymptomSections() {
    final symptomCounts = <Symptom, int>{};
    
    for (final entry in widget.entries) {
      for (final symptom in entry.symptoms) {
        symptomCounts[symptom] = (symptomCounts[symptom] ?? 0) + 1;
      }
    }
    
    final colors = [Colors.red, Colors.orange, Colors.blue, Colors.green, Colors.purple, Colors.teal];
    int colorIndex = 0;
    
    return symptomCounts.entries.map((e) {
      final color = colors[colorIndex % colors.length];
      colorIndex++;
      
      return PieChartSectionData(
        value: e.value.toDouble(),
        title: '${e.value}',
        color: color,
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }



  Widget _buildFlowNotes() {
    final flowAnalysis = _analyzeFlowPattern();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '🩸 Flow Pattern:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            flowAnalysis,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisPrescription() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryColor.withOpacity(0.1), AppTheme.secondaryColor.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.medical_services, color: AppTheme.primaryColor, size: 24),
              SizedBox(width: 12),
              Text(
                'Personalized Recommendations',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ..._getPersonalizedRecommendations().map((rec) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: rec['color'].withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(rec['icon'], color: rec['color'], size: 16),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        rec['title'],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        rec['description'],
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
    );
  }

  Widget _buildCheckInLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildLegendItem('Mood', Colors.green),
        _buildLegendItem('Energy', Colors.orange),
        _buildLegendItem('Pain', Colors.red),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.textMedium,
          ),
        ),
      ],
    );
  }

  Widget _buildCheckInNotes() {
    final analysis = _analyzeCheckInData();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '📝 Check-in Insights:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            analysis,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textMedium,
            ),
          ),
        ],
      ),
    );
  }

  List<FlSpot> _getEnergySpots() {
    final energyValues = <double>[];
    final now = DateTime.now();
    
    for (int i = 0; i < (_showMonthView ? 30 : 12); i++) {
      // Simulate energy data - replace with actual data
      energyValues.add(2.0 + (i % 5).toDouble());
    }
    
    return energyValues.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList();
  }

  List<FlSpot> _getPainSpots() {
    final painValues = <double>[];
    final now = DateTime.now();
    
    for (int i = 0; i < (_showMonthView ? 30 : 12); i++) {
      // Simulate pain data - replace with actual data
      painValues.add((i % 4).toDouble());
    }
    
    return painValues.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList();
  }

  String _analyzeCheckInData() {
    if (widget.entries.isEmpty) return 'Start tracking your daily check-ins to see patterns and insights.';
    
    return 'Your daily check-ins show patterns in mood (green), energy (orange), and pain levels (red). Track consistently to identify what helps you feel your best during your cycle.';
  }

  String _analyzeFlowPattern() {
    final flows = widget.entries.where((e) => e.flowIntensity != null).map((e) => e.flowIntensity!).toList();
    if (flows.isEmpty) return 'Track your flow to understand your cycle better.';
    
    final heavyDays = flows.where((f) => f == FlowIntensity.heavy).length;
    final lightDays = flows.where((f) => f == FlowIntensity.light).length;
    
    if (heavyDays > 3) {
      return 'You\'ve had several heavy flow days. Stay hydrated and consider iron-rich foods.';
    } else if (lightDays > heavyDays) {
      return 'Your flow has been mostly light. This is normal and varies for everyone.';
    } else {
      return 'Your flow pattern looks typical. Keep tracking to understand your normal cycle.';
    }
  }

  List<Map<String, dynamic>> _getPersonalizedRecommendations() {
    final recommendations = <Map<String, dynamic>>[];
    
    // Analyze mood patterns
    final recentMoods = widget.entries.take(7).where((e) => e.mood != null).map((e) => e.mood!).toList();
    final sadMoods = recentMoods.where((m) => m == Mood.sad || m == Mood.anxious).length;
    
    if (sadMoods > 3) {
      recommendations.add({
        'icon': Icons.spa,
        'color': Colors.purple,
        'title': 'Mood Support',
        'description': 'Try gentle breathing exercises or listen to calming music when feeling down.',
      });
    }
    
    // Analyze symptoms
    final commonSymptoms = widget.entries.expand((e) => e.symptoms).toList();
    if (commonSymptoms.where((s) => s == Symptom.cramps).length > 2) {
      recommendations.add({
        'icon': Icons.local_fire_department,
        'color': Colors.orange,
        'title': 'Pain Relief',
        'description': 'Use a heating pad for 15-20 minutes or try gentle stretching for cramp relief.',
      });
    }
    
    // General wellness
    recommendations.add({
      'icon': Icons.water_drop,
      'color': Colors.blue,
      'title': 'Stay Hydrated',
      'description': 'Drink plenty of water throughout your cycle to help reduce bloating and fatigue.',
    });
    
    recommendations.add({
      'icon': Icons.bedtime,
      'color': Colors.indigo,
      'title': 'Rest Well',
      'description': 'Aim for 8-9 hours of sleep, especially during your period when your body needs extra rest.',
    });
    
    return recommendations;
  }

  Color _getFlowColor(int index) {
    switch (index) {
      case 0:
        return Colors.pink.shade300;
      case 1:
        return Colors.red.shade400;
      case 2:
        return Colors.red.shade700;
      default:
        return AppTheme.primaryColor;
    }
  }
}