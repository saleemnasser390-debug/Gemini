import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reports = [
      'تقرير بالأرباح والخسائر', 'تقرير بكافة المصروفات', 'عرض فواتير المبيعات',
      'عرض فواتير المشتريات', 'تقرير بتعاملات الصندوق', 'تقرير بالمبالغ المتبقية عند العملاء',
      'تقرير بالمبالغ المتبقية للموردين', 'تقرير بالصيانات غير المكتملة', 'جرد البضاعة في المخزن',
      'إجمالي رأس المال بسعر الشراء', 'إجمالي رأس المال بسعر البيع', 'تقرير بكافة الفواتير',
      'تقرير بمبيعات الأصناف', 'تقرير بحركة العملاء', 'تقرير بحركة الموردين',
      'تقرير بحركة الصنف', 'تقرير بحركة الموظفين', 'تقرير بكافة السندات', 'تقرير بالأقساط المتبقية',
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('التقارير')),
      body: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: reports.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) => ListTile(
          tileColor: AppTheme.accentBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          title: Text(reports[i]),
          trailing: const Icon(Icons.chevron_right, color: Colors.white),
          onTap: () {},
        ),
      ),
    );
  }
}
