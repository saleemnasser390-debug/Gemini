import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المصروفات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(decoration: InputDecoration(hintText: 'البيان (مثال: فاتورة كهرباء)')),
          const SizedBox(height: 10),
          const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(hintText: 'المبلغ بالريال اليمني')),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accentBlue),
            onPressed: () {},
            child: const Text('حفظ', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 8),
          OutlinedButton(onPressed: () {}, child: const Text('تقرير بالمصروفات')),
          const SizedBox(height: 8),
          OutlinedButton(onPressed: () {}, child: const Text('شؤون الموظفين')),
        ],
      ),
    );
  }
}
