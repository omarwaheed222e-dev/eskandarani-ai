import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RadarScreen extends StatefulWidget {
  const RadarScreen({super.key});

  @override
  State<RadarScreen> createState() => _RadarScreenState();
}

class _RadarScreenState extends State<RadarScreen> {
  String _selectedZone = 'الكورنيش';

  final List> _spots = const [
    {'name': 'محطة الرمل', 'status': 'زحمة خفيفة • من 3 دقايق', 'zone': 'الكورنيش'},
    {'name': 'ستانلي', 'status': 'رايق ومناسب للقعدة • من 5 دقايق', 'zone': 'الكورنيش'},
    {'name': 'بحري والقلعة', 'status': 'حركة متوسطة • من دقيقتين', 'zone': 'بحري'},
    {'name': 'سموحة', 'status': 'مفتوح ونشط • الآن', 'zone': 'سموحة'},
  ];

  @override
  Widget build(BuildContext context) {
    final visible = _spots.where((s) => s['zone'] == _selectedZone).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('رادار إسكندرية')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              children: ['الكورنيش', 'بحري', 'سموحة'].map((zone) {
                final active = _selectedZone == zone;
                return ChoiceChip(
                  label: Text(zone),
                  selected: active,
                  selectedColor: AppTheme.turquoise.withOpacity(0.22),
                  onSelected: (_) => setState(() => _selectedZone = zone),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: visible.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final item = visible[i];
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.radar, color: AppTheme.navy),
                      title: Text(item['name']!),
                      subtitle: Text(item['status']!),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
