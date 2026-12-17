import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CashboxScreen extends StatelessWidget {
  const CashboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الصندوق')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('الرصيد الحالي: 0 ر.ي', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 14),
          const TextField(decoration: InputDecoration(hintText: 'البيان (مثال: فاتورة كهرباء)')),
          const SizedBox(height: 10),
          const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(hintText: 'المبلغ بالريال اليمني')),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accentBlue),
            onPressed: () {},
            child: const Text('إضافة المبلغ إلى الصندوق', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 8),
          OutlinedButton(onPressed: () {}, child: const Text('تقرير بحركة الصندوق')),
        ],
      ),
    );
  }
}
