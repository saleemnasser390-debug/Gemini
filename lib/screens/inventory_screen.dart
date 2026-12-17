import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/local_db.dart';
import 'add_product_screen.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  void _showProductsList(BuildContext context, {bool lowStockOnly = false}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.cardDark,
      builder: (_) => FutureBuilder<List<Map<String, dynamic>>>(
        future: LocalDB.getProducts(),
        builder: (ctx, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          var list = snap.data!;
          if (lowStockOnly) {
            list = list.where((p) => ((p['qty'] ?? 0) as num).toDouble() <= 5).toList();
          }
          if (list.isEmpty) {
            return const Center(child: Text('لا توجد أصناف للعرض'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: list.length,
            itemBuilder: (_, i) {
              final p = list[i];
              return Card(
                child: ListTile(
                  title: Text(p['name'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('الباركود: ${p['barcode'] ?? '-'}  |  سعر البيع: ${p['price'] ?? 0} ر.ي'),
                  trailing: Text('الكمية: ${p['qty'] ?? 0}',
                      style: const TextStyle(color: AppTheme.accentLight, fontWeight: FontWeight.bold)),
                ),
              );
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final buttons = [
      ('إضافة صنف جديد', Icons.add_circle_outline, () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const AddProductScreen()));
      }),
      ('الأصناف المتوفرة في المخزن', Icons.inventory_2_outlined, () {
        _showProductsList(context, lowStockOnly: false);
      }),
      ('أصناف تنفد قريباً', Icons.warning_amber_rounded, () {
        _showProductsList(context, lowStockOnly: true);
      }),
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
