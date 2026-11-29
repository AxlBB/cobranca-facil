import 'package:flutter/material.dart';

import '../../models/contact_history.dart';
import '../../repositories/history_repository.dart';
import 'package:intl/intl.dart';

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

  final _buscaController =
      TextEditingController();

  List<ContactHistory> historico = [];

  List<ContactHistory> historicoFiltrado = [];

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
      historicoFiltrado = lista;
      loading = false;
    });
  }

  void filtrarHistorico(
    String termo,
  ) {
    final busca =
        termo.toLowerCase().trim();

    setState(() {

      if (busca.isEmpty) {
        historicoFiltrado =
            historico;
        return;
      }

      historicoFiltrado =
          historico.where((item) {

        return item.nome
                .toLowerCase()
                .contains(busca) ||

            item.empresa
                .toLowerCase()
                .contains(busca) ||

            item.telefone
                .contains(busca);

      }).toList();
    });
  }

  String formatarData(
  DateTime data,
) {
  final agora = DateTime.now();

  final hoje = DateTime(
    agora.year,
    agora.month,
    agora.day,
  );

  final dataSemHora = DateTime(
    data.year,
    data.month,
    data.day,
  );

  final diferenca =
      hoje.difference(dataSemHora).inDays;

  if (diferenca == 0) {
    return 'Hoje ${DateFormat('HH:mm').format(data)}';
  }

  if (diferenca == 1) {
    return 'Ontem ${DateFormat('HH:mm').format(data)}';
  }

  return DateFormat(
    'dd/MM/yyyy',
  ).format(data);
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
      backgroundColor:
          Colors.grey.shade200,
      appBar: AppBar(
        title: const Text(
          'Histórico',
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.delete_forever,
            ),
            tooltip:
                'Limpar histórico',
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
      body: Column(
        children: [

          Padding(
            padding:
                const EdgeInsets.all(
              12,
            ),
            child: TextField(
              controller:
                  _buscaController,
              onChanged:
                  filtrarHistorico,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                prefixIcon:
                    const Icon(Icons.search),
                labelText:
                    'Buscar contato',
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child:
                historicoFiltrado.isEmpty

                    ? Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [

                          Icon(
                            Icons.history,
                            size: 80,
                            color:
                                Colors.grey.shade400,
                          ),

                          const SizedBox(
                            height: 16,
                          ),

                          const Text(
                            'Nenhum contato encontrado',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    )

                    : ListView.builder(
                        itemCount:
                            historicoFiltrado
                                .length,
                        itemBuilder:
                            (context,
                                index) {

                          final item =
                              historicoFiltrado[
                                  index];

                          return Card(
                            elevation: 3,
                            margin:
                                const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            child: ListTile(
                              isThreeLine: true,

                              onTap: () {
                                Navigator.pop(
                                  context,
                                  item,
                                );
                              },

                              onLongPress:
                                  () async {

                                final confirmar =
                                    await showDialog<bool>(
                                  context:
                                      context,
                                  builder:
                                      (
                                    context,
                                  ) {
                                    return AlertDialog(
                                      title:
                                          const Text(
                                        'Excluir Contato',
                                      ),
                                      content:
                                          const Text(
                                        'Deseja excluir este contato?',
                                      ),
                                      actions: [

                                        TextButton(
                                          onPressed:
                                              () {
                                            Navigator.pop(
                                              context,
                                              false,
                                            );
                                          },
                                          child:
                                              const Text(
                                            'Cancelar',
                                          ),
                                        ),

                                        TextButton(
                                          onPressed:
                                              () {
                                            Navigator.pop(
                                              context,
                                              true,
                                            );
                                          },
                                          child:
                                              const Text(
                                            'Excluir',
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );

                                if (confirmar !=
                                    true) {
                                  return;
                                }

                                await _repository
                                    .excluir(
                                  item.id!,
                                );

                                await carregarHistorico();
                              },

                              leading: CircleAvatar(
                                backgroundColor:
                                    Colors.green.shade100,
                                child: Icon(
                                  Icons.history,
                                  color:
                                      Colors.green.shade800,
                                ),
                              ),

                              title: Text(
                                item.nome
                                        .isEmpty
                                    ? item
                                        .telefone
                                    : item.nome,
                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                  fontSize: 20,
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

                                  const SizedBox(height: 2),

                                  Text(
                                    formatarData(
                                      item.criadoEm,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),

                              trailing: SizedBox(
                                width: 40,
                                child: GestureDetector(
                                  onTap: () async {

                                    if (item.favorito) {

                                      await _repository.desfavoritar(
                                        item.id!,
                                      );

                                    } else {

                                      await _repository.favoritar(
                                        item.id!,
                                      );

                                    }

                                    await carregarHistorico();
                                  },
                                  child: Icon(
                                    item.favorito
                                        ? Icons.star
                                        : Icons.star_border,
                                    color: item.favorito
                                        ? Colors.orange
                                        : Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}