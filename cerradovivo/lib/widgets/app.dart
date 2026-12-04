import 'package:material_ui/material_ui.dart'
import 'package:cerradovivo/screens/home_page.dart'

class CerradoVivoApp extends StatelessWidget {
  const CerradoVivoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cerrado Vivo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8D6E36)),
        useMaterial3: true
      ),

      home: const HomePage(),
    );
  }
}