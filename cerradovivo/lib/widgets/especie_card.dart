import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/models/especie.dart';
import 'package:cerradovivo/pages/detalhe_especie_page.dart';

class EspecieCard extends StatelessWidget {
  final Especie especie;
  const EspecieCard({super.key, required this.especie});

  @override
  Widget build(BuildContext context) {
    final fauna = especie.tipo == TipoEspecie.fauna;
    return Card(
      child: ListTile(
        leading: Hero(
          tag: especie.nomeCientifico, 
          child: Icon(fauna ? Icons.pets : Icons.local_florist, size: 32),
        ),
        title: Text(especie.nome),
        subtitle: Text(especie.nomeCientifico, style: TextStyle(fontStyle: FontStyle.italic),
        ),

        trailing: especie.ameacada ?
        const Icon(
          Icons.warning_amber,
          color: Colors.red,
          semanticLabel: 'Espécie Ameaçada',
        )

        : null,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetalheEspeciePage(especie: especie))
        ),
      )
    );
  }
}