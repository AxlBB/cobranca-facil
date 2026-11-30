import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:share_plus/share_plus.dart';

import '../../models/template_message.dart';
import '../../repositories/template_repository.dart';
import '../../services/template_backup_service.dart';
import 'edit_template_screen.dart';

class TemplatesScreen extends StatefulWidget {
  const TemplatesScreen({super.key});

  @override
  State<TemplatesScreen> createState() =>
      _TemplatesScreenState();
}

class _TemplatesScreenState
    extends State<TemplatesScreen> {
  final _repository =
      TemplateRepository();

  List<TemplateMessage> templates = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    carregarTemplates();
  }

  Future<void> carregarTemplates() async {
    final lista =
        await _repository.listar();

    setState(() {
      templates = lista;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.grey.shade200,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text(
          'Templates',
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.upload_file,
              color: Colors.green,
            ),
            tooltip: 'Exportar Templates',
            onPressed: () async {
              final templates =
                  await _repository
                      .listarTodos();

              final arquivo =
                  await TemplateBackupService
                      .gerarArquivo(
                templates,
              );

              await Share.shareXFiles(
                [
                  XFile(
                    arquivo.path,
                  ),
                ],
                text:
                    'Backup dos templates do Cobrança Fácil',
              );
            },
          ),

          IconButton(
            icon: const Icon(
              Icons.download,
              color: Colors.blue,
            ),
            tooltip: 'Importar Templates',
            onPressed: () async {
              final resultado =
                  await FilePicker.platform
                      .pickFiles(
                type: FileType.any,
              );

              if (resultado == null) {
                return;
              }

              final caminho =
                  resultado
                      .files
                      .single
                      .path;

              if (caminho == null) {
                return;
              }

              if (!caminho
                  .toLowerCase()
                  .endsWith('.json')) {

                if (!mounted) return;

                ScaffoldMessenger.of(
                        context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Selecione um arquivo JSON válido',
                    ),
                  ),
                );

                return;
              }

              try {
                final templates =
                    await TemplateBackupService
                        .importarArquivo(
                  caminho,
                );

                final resumo =
                    await _repository
                        .importar(
                  templates,
                );

                await carregarTemplates();

                if (!mounted) return;

                ScaffoldMessenger.of(
                        context)
                    .showSnackBar(
                  SnackBar(
                    content: Text(
                      '${resumo['importados']} templates importados • '
                      '${resumo['ignorados']} ignorados',
                    ),
                  ),
                );
              } catch (_) {
                if (!mounted) return;

                ScaffoldMessenger.of(
                        context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Arquivo inválido',
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
      floatingActionButton:
          FloatingActionButton.extended(
        backgroundColor:
            Colors.green,
        foregroundColor:
            Colors.white,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const EditTemplateScreen(),
            ),
          );

          await carregarTemplates();
        },
        icon: const Icon(
          Icons.add,
        ),
        label: const Text(
          'Novo Template',
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : templates.isEmpty

              ? Center(
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .center,
                    children: [
                      Icon(
                        Icons
                            .article_outlined,
                        size: 80,
                        color: Colors
                            .grey
                            .shade400,
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      const Text(
                        'Nenhum template cadastrado',
                        style:
                            TextStyle(
                          fontSize:
                              18,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      const Padding(
                        padding:
                            EdgeInsets
                                .symmetric(
                          horizontal:
                              32,
                        ),
                        child: Text(
                          'Toque no botão + para criar seu primeiro template',
                          textAlign:
                              TextAlign
                                  .center,
                        ),
                      ),
                    ],
                  ),
                )

              : Column(
                  children: [

                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.all(12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: Colors.blue.shade100,
                        ),
                        borderRadius:
                            BorderRadius.circular(
                          12,
                        ),
                      ),
                      child: Row(
                        children: [

                          Icon(
                            Icons.dashboard,
                            color:
                                Colors.blue.shade700,
                          ),

                          const SizedBox(width: 8),

                          Text(
                            '${templates.length} templates cadastrados',
                            style:
                                const TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child:
                          ListView.builder(
                        itemCount:
                            templates.length,
                        itemBuilder:
                            (
                          context,
                          index,
                        ) {
                          final template =
                              templates[
                                  index];

                          return Card(
                            margin:
                                const EdgeInsets.symmetric(
                              horizontal:
                                  12,
                              vertical:
                                  6,
                            ),
                            child:
                                ListTile(
                              leading: CircleAvatar(
                                backgroundColor:
                                    Colors.blue.shade100,
                                child: Icon(
                                  Icons.description,
                                  color:
                                      Colors.blue.shade800,
                                ),
                              ),

                              title: Text(
                                template.nome,
                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),

                              subtitle:
                                  Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [

                                  const SizedBox(
                                    height:
                                        4,
                                  ),

                                  Text(
                                    template
                                        .conteudo,
                                    maxLines:
                                        2,
                                    overflow:
                                        TextOverflow.ellipsis,
                                  ),

                                  const SizedBox(
                                    height:
                                        8,
                                  ),

                                  const Text(
                                    'Toque para editar',
                                    style:
                                        TextStyle(
                                      fontSize:
                                          11,
                                      color:
                                          Colors.grey,
                                    ),
                                  ),
                                ],
                              ),

                              onTap:
                                  () async {
                                await Navigator
                                    .push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (_) =>
                                            EditTemplateScreen(
                                      template:
                                          template,
                                    ),
                                  ),
                                );

                                await carregarTemplates();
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
                                        'Excluir Template',
                                      ),
                                      content:
                                          const Text(
                                        'Deseja realmente excluir este template?',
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
                                  template
                                      .id!,
                                );

                                await carregarTemplates();
                              },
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