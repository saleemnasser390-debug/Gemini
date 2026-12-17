import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PurchaseInvoiceScreen extends StatelessWidget {
  const PurchaseInvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('فاتورة مشتريات  |  5000')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              style: TextStyle(color: Colors.black87),
              decoration: InputDecoration(
                hintText: 'ابحث عن صنف أو امسح الباركود...',
                prefixIcon: Icon(Icons.search, color: Colors.black54),
              ),
            ),
          ),
          const Expanded(
            child: Center(child: Text('أضف أصنافاً لفاتورة المشتريات')),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentBlue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {},
                child: const Text('إتمام عملية الشراء', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
