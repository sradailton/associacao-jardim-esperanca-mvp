import 'package:flutter/material.dart';
import 'database/realm_config.dart';
import 'theme/app_theme.dart';
import 'views/home_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  RealmConfig.initialize();
  runApp(const AssociacaoApp());
}

class AssociacaoApp extends StatelessWidget {
  const AssociacaoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Associação Jardim Esperança',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomeView(),
    );
  }
}
