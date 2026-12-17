import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SalesInvoiceScreen extends StatefulWidget {
  const SalesInvoiceScreen({super.key});

  @override
  State<SalesInvoiceScreen> createState() => _SalesInvoiceScreenState();
}

class _SalesInvoiceScreenState extends State<SalesInvoiceScreen> {
  final List<Map<String, dynamic>> _items = [];
  double _discount = 0;

  double get _total => _items.fold(0, (s, e) => s + (e['price'] * e['qty']));
  double get _afterDiscount => (_total - _discount).clamp(0, double.infinity);

  void _addSampleItem() {
    setState(() {
      _items.add({'name': 'صنف تجريبي ${_items.length + 1}', 'price': 2500.0, 'qty': 1});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('فاتورة مبيعات  |  10000'),
        actions: [
          IconButton(icon: const Icon(Icons.qr_code_scanner), onPressed: _addSampleItem),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              style: const TextStyle(color: Colors.black87),
              decoration: InputDecoration(
                hintText: 'ابحث عن صنف أو امسح الباركود...',
                prefixIcon: const Icon(Icons.search, color: Colors.black54),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add_circle, color: AppTheme.accentBlue),
                  onPressed: _addSampleItem,
                ),
              ),
            ),
          ),
          Container(
            color: AppTheme.accentBlue.withOpacity(0.35),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: const Row(
              children: [
                Expanded(flex: 3, child: Text('الصنف', style: TextStyle(fontWeight: FontWeight.bold))),
                Expanded(child: Text('السعر', textAlign: TextAlign.center)),
                Expanded(child: Text('الكمية', textAlign: TextAlign.center)),
                Expanded(child: Text('الإجمالي', textAlign: TextAlign.end)),
              ],
            ),
          ),
          Expanded(
            child: _items.isEmpty
                ? const Center(child: Text('لا توجد أصناف في الفاتورة', style: TextStyle(color: Colors.white60)))
                : ListView.builder(
                    itemCount: _items.length,
                    itemBuilder: (_, i) {
                      final it = _items[i];
                      return ListTile(
                        title: Row(
                          children: [
                            Expanded(flex: 3, child: Text(it['name'])),
                            Expanded(child: Text('${it['price']}', textAlign: TextAlign.center)),
                            Expanded(child: Text('${it['qty']}', textAlign: TextAlign.center)),
                            Expanded(
                              child: Text(
                                '${it['price'] * it['qty']}',
                                textAlign: TextAlign.end,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: AppTheme.cardDark,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('الإجمالي: ${_total.toStringAsFixed(0)} ر.ي'),
                    Text('بعد الخصم: ${_afterDiscount.toStringAsFixed(0)} ر.ي',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.accentLight)),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accentBlue),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم حفظ الفاتورة (بيع سريع)')),
                          );
                        },
                        child: const Text('بيع سريع', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم إتمام عملية البيع بنجاح')),
                          );
                        },
                        child: const Text('إتمام عملية البيع', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
