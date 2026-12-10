import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:cerradovivo/pages/novo_avistamento_page.dart';
import 'package:cerradovivo/providers/avistamento_provider.dart';

class MeusAvistamentosPage extends StatelessWidget {
  const MeusAvistamentosPage({super.key});

  @override
  Widget build(BuildContext context) {
    final itens = context.watch<AvistamentoProvider>().itens;
    return Scaffold(
      appBar: AppBar(title: const Text('Meus avistamentos')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Novo avistamento',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const NovoAvistamentoPage()),
        ),
        child: const Icon(Icons.add),
      ),
      body: itens.isEmpty
          ? const Center(child: Text('Nenhum avistamento registrado.'))
          : ListView.builder(
              itemCount: itens.length,
              itemBuilder: (_, index) {
                final avistamento = itens[index];
                return Dismissible(
                  key: ObjectKey(avistamento),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    context.read<AvistamentoProvider>().remover(avistamento);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${avistamento.especie.nome} removido.'),
                      ),
                    );
                  },
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${avistamento.quantidade}'),
                    ),
                    title: Text(avistamento.especie.nome),
                    subtitle: Text(
                      '${avistamento.local} - ${avistamento.data}',
                    ),
                  ),
                );
              },
            ),
    );
  }
}
