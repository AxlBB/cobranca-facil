import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../models/template_message.dart';
import '../../repositories/template_repository.dart';
import '../../services/template_backup_service.dart';
import 'edit_template_screen.dart';
import 'package:file_picker/file_picker.dart';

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
      appBar: AppBar(
        title: const Text(
          'Templates',
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.upload_file,
            ),
            tooltip:
                'Exportar Templates',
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
            ),
            tooltip: 'Importar Templates',
            onPressed: () async {

              final resultado =
                  await FilePicker.platform.pickFiles(
                type: FileType.custom,
                allowedExtensions: ['json'],
              );

              if (resultado == null) {
                return;
              }

              final caminho =
                  resultado.files.single.path;

              if (caminho == null) {
                return;
              }

              final templates =
                  await TemplateBackupService
                      .importarArquivo(
                caminho,
              );

              await _repository.importar(
                templates,
              );

              await carregarTemplates();

              if (!mounted) return;

              ScaffoldMessenger.of(context)
                  .showSnackBar(
                const SnackBar(
                  content: Text(
                    'Templates importados com sucesso!',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton:
          FloatingActionButton(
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
        child: const Icon(
          Icons.add,
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : templates.isEmpty
              ? const Center(
                  child: Text(
                    'Nenhum template cadastrado',
                  ),
                )
              : ListView.builder(
                  itemCount:
                      templates.length,
                  itemBuilder:
                      (context, index) {
                    final template =
                        templates[index];

                    return ListTile(
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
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
                            await showDialog<
                                bool>(
                          context:
                              context,
                          builder:
                              (context) {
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
                          template.id!,
                        );

                        await carregarTemplates();
                      },
                      title: Text(
                        template.nome,
                      ),
                      subtitle: Text(
                        template.conteudo,
                        maxLines: 2,
                        overflow:
                            TextOverflow
                                .ellipsis,
                      ),
                    );
                  },
                ),
    );
  }
}