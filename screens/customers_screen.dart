import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = ['إضافة عميل جديد', 'المبالغ المتبقية عند العملاء', 'عرض العملاء الحاليين', 'حذف عميل حالي'];
    return Scaffold(
      appBar: AppBar(title: const Text('إدارة العملاء')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: actions.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) => ListTile(
          tileColor: AppTheme.accentBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          leading: const Icon(Icons.person, color: Colors.white),
          title: Text(actions[i], style: const TextStyle(fontWeight: FontWeight.bold)),
          onTap: () {},
        ),
      ),
    );
  }
}
