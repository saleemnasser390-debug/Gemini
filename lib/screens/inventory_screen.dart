import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'add_product_screen.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final buttons = [
      ('إضافة صنف جديد', Icons.add_circle_outline, () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const AddProductScreen()));
      }),
      ('الأصناف المتوفرة في المخزن', Icons.inventory_2_outlined, () {}),
      ('أصناف تنفد قريباً', Icons.warning_amber_rounded, () {}),
      ('العمليات المخزنية', Icons.swap_horiz, () {}),
      ('إضافة تصنيف جديد', Icons.category_outlined, () {}),
      ('إضافة وحدة صنف', Icons.straighten, () {}),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('إدارة المخزن')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: buttons.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) => ListTile(
          tileColor: AppTheme.accentBlue.withOpacity(0.85),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          leading: Icon(buttons[i].$2, color: Colors.white),
          title: Text(buttons[i].$1, style: const TextStyle(fontWeight: FontWeight.bold)),
          onTap: buttons[i].$3,
        ),
      ),
    );
  }
}
