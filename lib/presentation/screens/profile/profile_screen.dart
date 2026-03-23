import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.profile)),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          CircleAvatar(
            radius: 50,
            child: Icon(Icons.person, size: 50),
          ),
          SizedBox(height: 16),
          Center(
            child: Text('المستخدم', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ),
          SizedBox(height: 32),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('الإعدادات'),
          ),
          ListTile(
            leading: Icon(Icons.history),
            title: Text('سجل الفحوصات'),
          ),
          ListTile(
            leading: Icon(Icons.directions_car),
            title: Text('إدارة السيارات'),
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text('حول التطبيق'),
          ),
        ],
      ),
    );
  }
}

