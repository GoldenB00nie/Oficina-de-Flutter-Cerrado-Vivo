import 'package:cerradovivo/models/especie.dart';

class Avistamento {
  final Especie especie;
  final String local;
  final int quantidade;
  final DateTime data;

  Avistamento({
    required this.especie,
    required this.local,
    required this.quantidade,
    required this.data,
  });

  String get dataFormatada {
    String dois (int n) => n.toString().padLeft(2, '0');
    return '${dois(data.day)}/${dois(data.month)}/${data.year} '
        '${dois(data.hour)}:${dois(data.minute)}';
  }
}