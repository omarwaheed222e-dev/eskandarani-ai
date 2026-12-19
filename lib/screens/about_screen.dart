import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('عن التطبيق')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [
            CircleAvatar(
              radius: 40,
              backgroundColor: AppTheme.navy,
              child: Text('🌊', style: TextStyle(fontSize: 34)),
            ),
            SizedBox(height: 14),
            Text(
              'إسكندراني AI',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 6),
            Text('الإصدار التجريبي Beta 1.0'),
            SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: Icon(Icons.person, color: AppTheme.turquoise),
                title: Text('Developed by OMAR WAHEED'),
                subtitle: Text('© 2026 — جميع الحقوق محفوظة'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
