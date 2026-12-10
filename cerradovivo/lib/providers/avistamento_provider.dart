import 'package:flutter/foundation.dart';
import 'package:cerradovivo/models/avistamento.dart';

class AvistamentoProvider extends ChangeNotifier {
  final List<Avistamento> _itens = [];
  List<Avistamento> get itens => List.unmodifiable(_itens);

  void adicionar(Avistamento avistamento) {
    _itens.add(avistamento);
    notifyListeners();
  }

  void remover(Avistamento avistamento) {
    _itens.remove(avistamento);
    notifyListeners();
  }
}