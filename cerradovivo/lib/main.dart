import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/app.dart';
import 'package:provider/provider.dart';
import 'package:cerradovivo/providers/avistamento_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AvistamentoProvider(),
      child: const CerradoVivoApp(),
    ),
  );
}