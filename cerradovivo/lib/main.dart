import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/app.dart';
import 'package:provider/provider.dart';
import 'package:cerradovivo/providers/avistamento_provider.dart';
import 'package:cerradovivo/providers/favoritos_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AvistamentoProvider()),
        ChangeNotifierProvider(create: (_) => FavoritosProvider()..carregar()),
      ],
      child: const CerradoVivoApp(),
    ),
  );
}
