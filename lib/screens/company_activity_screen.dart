import 'package:flutter/material.dart';

class CompanyActivityScreen extends StatelessWidget {
  const CompanyActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      'إجمالي المبيعات', 'تكلفة المبيعات', 'إجمالي المشتريات', 'إجمالي الإيرادات',
      'إجمالي الصندوق', 'إجمالي المصروفات', 'صافي الأرباح', 'الديون علينا (للموردين)',
      'الديون لنا (عند العملاء)', 'إيرادات الصيانة', 'إيرادات البرمجة', 'مردود المبيعات', 'مردود المشتريات',
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('حركة الشركة')),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: stats.length,
        itemBuilder: (_, i) => Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            title: Text(stats[i], style: const TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Text('0 ر.ي', style: TextStyle(color: Colors.lightBlueAccent)),
          ),
        ),
      ),
    );
  }
}
