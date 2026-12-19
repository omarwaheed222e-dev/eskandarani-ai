import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OfflineHubScreen extends StatefulWidget {
  const OfflineHubScreen({super.key});

  @override
  State<OfflineHubScreen> createState() => _OfflineHubScreenState();
}

class _OfflineHubScreenState extends State<OfflineHubScreen> {
  final _aController = TextEditingController(text: '100');
  final _bController = TextEditingController(text: '50');
  double? _result;

  void _calc(String op) {
    final a = double.tryParse(_aController.text.trim()) ?? 0;
    final b = double.tryParse(_bController.text.trim()) ?? 0;
    setState(() {
      switch (op) {
        case '+':
          _result = a + b;
          break;
        case '-':
          _result = a - b;
          break;
        case '*':
          _result = a * b;
          break;
        case '/':
          _result = b == 0 ? null : a / b;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('أدوات أوفلاين')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'آلة حاسبة سريعة',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _aController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'الرقم الأول'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _bController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'الرقم الثاني'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: ['+', '-', '*', '/'].map((op) {
                      return ElevatedButton(
                        onPressed: () => _calc(op),
                        child: Text(op),
                      );
                    }).toList(),
                  ),
                  if (_result != null) ...[
                    const SizedBox(height: 10),
                    Text('النتيجة: $_result', style: const TextStyle(fontSize: 16)),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.local_police, color: AppTheme.navy),
                  title: Text('النجدة'),
                  subtitle: Text('122'),
                ),
                ListTile(
                  leading: Icon(Icons.medical_services, color: AppTheme.navy),
                  title: Text('الإسعاف'),
                  subtitle: Text('123'),
                ),
                ListTile(
                  leading: Icon(Icons.fire_truck, color: AppTheme.navy),
                  title: Text('المطافي'),
                  subtitle: Text('180'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
