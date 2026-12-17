import 'package:flutter/material.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إضافة صنف جديد')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(decoration: InputDecoration(hintText: 'الباركود (مثال: 10001)')),
          const SizedBox(height: 10),
          const TextField(decoration: InputDecoration(hintText: 'اسم الصنف بالكامل')),
          const SizedBox(height: 10),
          const TextField(decoration: InputDecoration(hintText: 'ملاحظات إضافية')),
          const SizedBox(height: 10),
          const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(hintText: 'سعر الشراء')),
          const SizedBox(height: 10),
          const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(hintText: 'سعر البيع - تجزئة')),
          const SizedBox(height: 10),
          const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(hintText: 'سعر البيع - جملة')),
          const SizedBox(height: 10),
          const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(hintText: 'سعر البيع - حد أدنى')),
          const SizedBox(height: 10),
          const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(hintText: 'الكمية المتوفرة في المخزن')),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.symmetric(vertical: 14)),
            onPressed: () => Navigator.pop(context),
            child: const Text('حفظ البيانات', style: TextStyle(color: Colors.white, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
