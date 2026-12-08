import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/data/especies_data.dart';
import 'package:cerradovivo/models/especie.dart';
import 'package:cerradovivo/widgets/especie_card.dart';

enum _Filtro { todos, fauna, flora }

class EspeciesPage extends StatefulWidget {
  const EspeciesPage({super.key});

  @override
  State<EspeciesPage> createState() => _EspeciesPageState();
}

class _EspeciesPageState extends State<EspeciesPage> {
  _Filtro _filtro = _Filtro.todos;
  List<Especie> get _lista => switch (_filtro) {
    _Filtro.todos => especiesCerrado,
    _Filtro.fauna => especiesCerrado.where((e) => e.tipo == TipoEspecie.fauna).toList(),
    _Filtro.flora => especiesCerrado.where((e) => e.tipo == TipoEspecie.flora).toList(),
  };

  @override
  Widget build(BuildContext context) {
    final lista = _lista;
    return Scaffold(
      appBar: AppBar(title: const Text('Espécies do Cerrado')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: SegmentedButton<_Filtro>(
              segments: const [
                ButtonSegment(value: _Filtro.todos, label: Text('Todos')),
                ButtonSegment(
                  value: _Filtro.fauna, label: Text('Fauna'),
                  icon: Icon(Icons.pets)
                ),
                ButtonSegment(
                  value: _Filtro.flora, label: Text('Flora'),
                  icon: Icon(Icons.eco),
                ),
              ],
              selected: {_filtro},
              onSelectionChanged: (selecionados) {
                setState(() {
                  _filtro = selecionados.first;
                });
              },
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constrants) {
                // Tablet / Tela larga: grade
                if(constrants.maxWidth >= 600) {
                  return GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate: 
                      const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 320,
                        childAspectRatio: 3,
                      ),
                   itemCount: lista.length, 
                   itemBuilder: (_, index) => EspecieCard(especie: lista[index]),
                  );
                }
                // Celular / Tela estreita: lista
                return ListView.builder(
                  itemCount: lista.length,
                  itemBuilder: (_, index) => EspecieCard(especie: lista[index]),
                );
              },
            ),
          )
        ],
      )
    );
  }
}