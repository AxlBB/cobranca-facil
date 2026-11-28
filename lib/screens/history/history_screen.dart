import 'package:flutter/material.dart';

import '../../models/contact_history.dart';
import '../../repositories/history_repository.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() =>
      _HistoryScreenState();
}

class _HistoryScreenState
    extends State<HistoryScreen> {

  final _repository =
      HistoryRepository();

  List<ContactHistory> historico = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    carregarHistorico();
  }

  Future<void> carregarHistorico() async {

    final lista =
        await _repository.listar();

    setState(() {
      historico = lista;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    if (loading) {
      return const Scaffold(
        body: Center(
          child:
              CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Histórico',
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.delete_forever,
            ),
            tooltip: 'Limpar histórico',
            onPressed: () async {

              final confirmar =
                  await showDialog<bool>(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text(
                      'Limpar Histórico',
                    ),
                    content: const Text(
                      'Deseja realmente remover todos os registros?',
                    ),
                    actions: [

                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                            false,
                          );
                        },
                        child: const Text(
                          'Cancelar',
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                            true,
                          );
                        },
                        child: const Text(
                          'Limpar',
                        ),
                      ),

                    ],
                  );
                },
              );

              if (confirmar != true) {
                return;
              }

              await _repository.limpar();

              await carregarHistorico();
            },

          ),
        ],
      ),
      body: historico.isEmpty

          ? const Center(
              child: Text(
                'Nenhum contato encontrado',
              ),
            )

          : ListView.builder(
              itemCount: historico.length,
              itemBuilder:
                  (context, index) {

                final item =
                    historico[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(
                        Icons.history,
                      ),
                    ),

                    title: Text(
                      item.nome.isEmpty
                          ? item.telefone
                          : item.nome,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(item.empresa),

                        const SizedBox(height: 4),

                        Text(
                          item.telefone,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),

                    trailing: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Text(
                          item.templateNome,
                          style: const TextStyle(
                            fontSize: 11,
                          ),
                        ),

                        Text(
                          '${item.criadoEm.day}/${item.criadoEm.month}',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}