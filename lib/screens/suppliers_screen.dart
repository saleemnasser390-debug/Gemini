import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SuppliersScreen extends StatelessWidget {
  const SuppliersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = ['إضافة مورد جديد', 'المبالغ المتبقية للموردين', 'عرض الموردين الحاليين', 'حذف مورد حالي'];
    return Scaffold(
      appBar: AppBar(title: const Text('إدارة الموردين')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: actions.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) => ListTile(
          tileColor: AppTheme.accentBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          leading: const Icon(Icons.local_shipping, color: Colors.white),
          title: Text(actions[i], style: const TextStyle(fontWeight: FontWeight.bold)),
          onTap: () {},
        ),
      ),
    );
  }
}
