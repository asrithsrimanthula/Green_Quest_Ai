// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/app_shell.dart';
import 'theme/gq_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const GreenQuestApp());
}

class GreenQuestApp extends StatelessWidget {
  const GreenQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GreenQuest AI — Solve Challenges. Earn Rewards. Save Our Planet.',
      debugShowCheckedModeBanner: false,
      theme: GqTheme.light(),
      home: const GreenQuestAppShell(),
    );
  }
}
