import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/local_db.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  String _formatDate(dynamic iso) {
    final s = (iso ?? '').toString();
    if (s.length >= 10) return s.substring(0, 10);
    return '-';
  }

  void _openReportSheet(
    BuildContext context, {
    required String title,
    required Future<Widget> Function() builder,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.bgDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.72,
        minChildSize: 0.45,
        maxChildSize: 0.94,
        builder: (ctx, scrollCtrl) => Column(
          children: [
            Container(
              width: 44,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const Divider(color: Colors.white12),
            Expanded(
              child: FutureBuilder<Widget>(
                future: builder(),
                builder: (_, snap) {
                  if (snap.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snap.hasError) {
                    return Center(
                      child: Text(
                        'حدث خطأ أثناء تحميل التقرير:\n${snap.error}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    );
                  }
                  return snap.data ?? const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState(String msg) => Center(
        child: Text(msg, style: const TextStyle(color: Colors.white60, fontSize: 15)),
      );

  Widget _summaryCard(String label, double value, {Color color = AppTheme.accentLight}) => Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          trailing: Text(
            '${value.toStringAsFixed(0)} ر.ي',
            style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> reports = [
      {
        'title': 'تقرير بالأرباح والخسائر',
        'icon': Icons.trending_up,
        'action': () => _openReportSheet(
              context,
              title: 'تقرير الأرباح والخسائر',
              builder: () async {
                final s = await LocalDB.getCompanySummary();
                final net = s['netProfit'] ?? 0;
                return ListView(
                  padding: const EdgeInsets.all(14),
                  children: [
                    _summaryCard('إجمالي المبيعات', s['sales'] ?? 0, color: Colors.greenAccent),
                    _summaryCard('إجمالي المشتريات', s['purchases'] ?? 0, color: Colors.orangeAccent),
                    _summaryCard('إجمالي المصروفات', s['expenses'] ?? 0, color: Colors.redAccent),
                    _summaryCard(
                      'صافي الربح / الخسارة',
                      net,
                      color: net >= 0 ? Colors.greenAccent : Colors.redAccent,
                    ),
                    _summaryCard('رصيد الصندوق الحالي', s['cash'] ?? 0),
                  ],
                );
              },
            ),
      },
      {
        'title': 'عرض فواتير المبيعات',
        'icon': Icons.point_of_sale,
        'action': () => _openReportSheet(
              context,
              title: 'فواتير المبيعات',
              builder: () async {
                final list = await LocalDB.getSales();
                if (list.isEmpty) return _emptyState('لا توجد فواتير مبيعات مسجلة بعد');
                final totalAll = list.fold<double>(
                  0,
                  (sum, e) => sum + ((e['total'] ?? 0) as num).toDouble(),
                );
                return ListView(
                  padding: const EdgeInsets.all(14),
                  children: [
                    _summaryCard('إجمالي المبيعات (${list.length} فاتورة)', totalAll, color: Colors.greenAccent),
                    ...list.map((inv) {
                      final total = ((inv['total'] ?? 0) as num).toDouble();
                      final discount = ((inv['discount'] ?? 0) as num).toDouble();
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text('فاتورة #${inv['id'] ?? '-'}  |  ${inv['customerName'] ?? 'عميل نقدي'}'),
                          subtitle: Text('التاريخ: ${_formatDate(inv['date'])}  |  الخصم: ${discount.toStringAsFixed(0)} ر.ي'),
                          trailing: Text(
                            '${total.toStringAsFixed(0)} ر.ي',
                            style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    }),
                  ],
                );
              },
            ),
      },
      {
        'title': 'عرض فواتير المشتريات',
        'icon': Icons.shopping_cart,
        'action': () => _openReportSheet(
              context,
              title: 'فواتير المشتريات',
              builder: () async {
                final list = await LocalDB.getPurchases();
                if (list.isEmpty) return _emptyState('لا توجد فواتير مشتريات مسجلة بعد');
                final totalAll = list.fold<double>(
                  0,
                  (sum, e) => sum + ((e['total'] ?? 0) as num).toDouble(),
                );
                return ListView(
                  padding: const EdgeInsets.all(14),
                  children: [
                    _summaryCard('إجمالي المشتريات (${list.length} فاتورة)', totalAll, color: Colors.orangeAccent),
                    ...list.map((inv) {
                      final total = ((inv['total'] ?? 0) as num).toDouble();
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text('فاتورة #${inv['id'] ?? '-'}  |  ${inv['supplierName'] ?? 'مورد نقدي'}'),
                          subtitle: Text('التاريخ: ${_formatDate(inv['date'])}'),
                          trailing: Text(
                            '${total.toStringAsFixed(0)} ر.ي',
                            style: const TextStyle(color: Colors.orangeAccent, fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    }),
                  ],
                );
              },
            ),
      },
      {
        'title': 'تقرير بكافة المصروفات',
        'icon': Icons.money_off,
        'action': () => _openReportSheet(
              context,
              title: 'تقرير المصروفات',
              builder: () async {
                final list = await LocalDB.getExpenses();
                if (list.isEmpty) return _emptyState('لا توجد مصروفات مسجلة بعد');
                final total = list.fold<double>(
                  0,
                  (sum, e) => sum + ((e['amount'] ?? 0) as num).toDouble(),
                );
                return ListView(
                  padding: const EdgeInsets.all(14),
                  children: [
                    _summaryCard('إجمالي المصروفات', total, color: Colors.redAccent),
                    ...list.map((e) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            title: Text(e['title']?.toString() ?? 'مصروف'),
                            subtitle: Text('التاريخ: ${_formatDate(e['date'])}'),
                            trailing: Text(
                              '${((e['amount'] ?? 0) as num).toStringAsFixed(0)} ر.ي',
                              style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                            ),
                          ),
                        )),
                  ],
                );
              },
            ),
      },
      {
        'title': 'تقرير بتعاملات الصندوق',
        'icon': Icons.account_balance_wallet,
        'action': () => _openReportSheet(
              context,
              title: 'تعاملات الصندوق',
              builder: () async {
                final list = await LocalDB.getCashTransactions();
                final balance = await LocalDB.getCashBalance();
                if (list.isEmpty) return _emptyState('لا توجد حركات في الصندوق بعد');
                return ListView(
                  padding: const EdgeInsets.all(14),
                  children: [
                    _summaryCard('الرصيد الحالي للصندوق', balance),
                    ...list.map((tx) {
                      final isOut = tx['type'] == 'out';
                      final amt = ((tx['amount'] ?? 0) as num).toDouble();
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: Icon(
                            isOut ? Icons.arrow_upward : Icons.arrow_downward,
                            color: isOut ? Colors.redAccent : Colors.greenAccent,
                          ),
                          title: Text(tx['title']?.toString() ?? ''),
                          subtitle: Text('التاريخ: ${_formatDate(tx['date'])}'),
                          trailing: Text(
                            '${isOut ? '-' : '+'}${amt.toStringAsFixed(0)} ر.ي',
                            style: TextStyle(
                              color: isOut ? Colors.redAccent : Colors.greenAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                );
              },
            ),
      },
      {
        'title': 'تقرير بالمبالغ المتبقية عند العملاء',
        'icon': Icons.people,
        'action': () => _openReportSheet(
              context,
              title: 'أرصدة العملاء (لنا)',
              builder: () async {
                final list = (await LocalDB.getCustomers())
                    .where((c) => ((c['balance'] ?? 0) as num).toDouble() != 0)
                    .toList();
                if (list.isEmpty) return _emptyState('لا توجد مبالغ متبقية عند العملاء');
                final total = list.fold<double>(
                  0,
                  (sum, e) => sum + ((e['balance'] ?? 0) as num).toDouble(),
                );
                return ListView(
                  padding: const EdgeInsets.all(14),
                  children: [
                    _summaryCard('إجمالي الديون لنا', total, color: Colors.amberAccent),
                    ...list.map((c) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            title: Text(c['name']?.toString() ?? ''),
                            subtitle: Text('هاتف: ${c['phone'] ?? '-'}'),
                            trailing: Text(
                              '${((c['balance'] ?? 0) as num).toStringAsFixed(0)} ر.ي',
                              style: const TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold),
                            ),
                          ),
                        )),
                  ],
                );
              },
            ),
      },
      {
        'title': 'تقرير بالمبالغ المتبقية للموردين',
        'icon': Icons.local_shipping,
        'action': () => _openReportSheet(
              context,
              title: 'أرصدة الموردين (علينا)',
              builder: () async {
                final list = (await LocalDB.getSuppliers())
                    .where((s) => ((s['balance'] ?? 0) as num).toDouble() != 0)
                    .toList();
                if (list.isEmpty) return _emptyState('لا توجد مبالغ متبقية للموردين');
                final total = list.fold<double>(
                  0,
                  (sum, e) => sum + ((e['balance'] ?? 0) as num).toDouble(),
                );
                return ListView(
                  padding: const EdgeInsets.all(14),
                  children: [
                    _summaryCard('إجمالي الديون علينا', total, color: Colors.redAccent),
                    ...list.map((s) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            title: Text(s['name']?.toString() ?? ''),
                            subtitle: Text('هاتف: ${s['phone'] ?? '-'}'),
                            trailing: Text(
                              '${((s['balance'] ?? 0) as num).toStringAsFixed(0)} ر.ي',
                              style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                            ),
                          ),
                        )),
                  ],
                );
              },
            ),
      },
      {
        'title': 'جرد البضاعة في المخزن',
        'icon': Icons.inventory_2,
        'action': () => _openReportSheet(
              context,
              title: 'جرد البضاعة في المخزن',
              builder: () async {
                final list = await LocalDB.getProducts();
                if (list.isEmpty) return _emptyState('المخزن فارغ حالياً');
                return ListView.builder(
                  padding: const EdgeInsets.all(14),
                  itemCount: list.length,
                  itemBuilder: (_, i) {
                    final p = list[i];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text(p['name']?.toString() ?? ''),
                        subtitle: Text('شراء: ${p['buyPrice'] ?? 0}  |  بيع: ${p['price'] ?? 0} ر.ي'),
                        trailing: Text(
                          'الكمية: ${p['qty'] ?? 0}',
                          style: const TextStyle(color: AppTheme.accentLight, fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
      },
      {
        'title': 'إجمالي رأس المال بسعر الشراء والبيع',
        'icon': Icons.account_balance,
        'action': () => _openReportSheet(
              context,
              title: 'قيمة رأس المال المخزني',
              builder: () async {
                final list = await LocalDB.getProducts();
                double buyCap = 0;
                double sellCap = 0;
                for (final p in list) {
                  final qty = ((p['qty'] ?? 0) as num).toDouble();
                  final buy = ((p['buyPrice'] ?? 0) as num).toDouble();
                  final sell = ((p['price'] ?? 0) as num).toDouble();
                  buyCap += qty * buy;
                  sellCap += qty * sell;
                }
                return ListView(
                  padding: const EdgeInsets.all(14),
                  children: [
                    _summaryCard('رأس المال بسعر الشراء', buyCap, color: Colors.orangeAccent),
                    _summaryCard('رأس المال بسعر البيع', sellCap, color: Colors.greenAccent),
                    _summaryCard('الربح المتوقع من المخزون', sellCap - buyCap),
                  ],
                );
              },
            ),
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('التقارير')),
      body: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: reports.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final r = reports[i];
          return ListTile(
            tileColor: AppTheme.accentBlue,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            leading: Icon(r['icon'] as IconData, color: Colors.white),
            title: Text(
              r['title'] as String,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: const Icon(Icons.chevron_right, color: Colors.white),
            onTap: r['action'] as VoidCallback,
          );
        },
      ),
    );
  }
}
