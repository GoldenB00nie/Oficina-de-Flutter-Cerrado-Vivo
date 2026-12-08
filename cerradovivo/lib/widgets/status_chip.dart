import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/models/especie.dart';

class StatusChip extends StatelessWidget {
  final Especie especie;
  const StatusChip({super.key, required this.especie});

  Color get _cor => switch(especie.status) {
    'LC' => Colors.green,
    'NT' => Colors.lightGreen,
    'VU' => Colors.orange,
    'EN' => Colors.deepOrange,
    'CR' => Colors.red,
    _    => Colors.grey,
  };

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(Icons.circle, color: _cor, size:16),
      label: Text('${especie.status} - ${especie.statusDescricao}'),
    );
  }
}