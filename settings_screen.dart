import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = [
      'إعدادات الفواتير', 'إعدادات الأصناف', 'إعدادات البيع والشراء', 'إعدادات الطباعة',
      'إعدادات توليد الباركود', 'إعدادات النظام', 'إعدادات الضريبة', 'ترقيم السندات والفواتير',
      'تنسيق التقارير', 'إرسال الإشعارات النصية', 'إعدادات الصناديق والبنوك', 'إعدادات العملة',
      'تعديل مسميات النظام', 'إدارة الأمان والصلاحيات', 'تخزين واستعادة البيانات (Google Drive)', 'الإقفال السنوي',
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: settings.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) => ListTile(
          tileColor: AppTheme.cardDark,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(settings[i]),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {},
        ),
      ),
    );
  }
}
