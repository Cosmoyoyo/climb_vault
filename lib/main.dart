import 'package:flutter/material.dart';

// Phase 0：工程骨架。
// 当前只有入口首页（两个模块占位）。
// 真正的签到 / 线路界面在 Phase 1 实现。
void main() {
  runApp(const ClimbLogApp());
}

class ClimbLogApp extends StatelessWidget {
  const ClimbLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '攀岩记录',
      // 用 Material 3 + 攀岩感的暖橙色作为主题种子色。
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepOrange),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('攀岩记录')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _ModuleTile(
            icon: Icons.check_circle_outline,
            title: '签到',
            subtitle: '门店 · 时间 · 完攀后身体情况（Phase 1）',
          ),
          const SizedBox(height: 12),
          _ModuleTile(
            icon: Icons.terrain_outlined,
            title: '线路记录',
            subtitle: '缩略图 · 难度 · 技巧 · 体验（Phase 1）',
          ),
        ],
      ),
    );
  }
}

// 首页模块卡片：点击暂时提示“开发中”，Phase 1 会接入真实页面。
class _ModuleTile extends StatelessWidget {
  const _ModuleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.deepOrange),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('该模块将在 Phase 1 实现')),
          );
        },
      ),
    );
  }
}
