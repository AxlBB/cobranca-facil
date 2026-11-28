import 'package:flutter/material.dart';

import '../settings/settings_screen.dart';
import '../templates/templates_screen.dart';
import '../../models/app_settings.dart';
import '../../models/template_message.dart';
import '../../repositories/settings_repository.dart';
import '../../repositories/template_repository.dart';
import '../../services/template_service.dart';
import '../../services/whatsapp_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_multi_formatter/flutter_multi_formatter.dart';
import '../../models/contact_history.dart';
import '../../repositories/history_repository.dart';
import '../history/history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  final _settingsRepository =
      SettingsRepository();

  final _templateRepository =
      TemplateRepository();

  final _historyRepository =
    HistoryRepository();

  final _telefoneController =
      TextEditingController();

  final _nomeController =
      TextEditingController();

  final _empresaController =
      TextEditingController();

      

  List<TemplateMessage> _templates = [];

  TemplateMessage? _templateSelecionado;

  String _analista = '';

  String _mensagemGerada = '';

  bool _loading = true;

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  Future<void> carregarDados() async {

    final AppSettings settings =
        await _settingsRepository.obter();

    final templates =
        await _templateRepository.listar();

    setState(() {
      _analista =
          settings.nomeAnalista;

      _templates = templates;

      if (templates.isNotEmpty) {
        _templateSelecionado =
            templates.first;
      }

      _loading = false;
    });

    gerarMensagem();
  }

  void gerarMensagem() {

    if (_templateSelecionado == null) {
      return;
    }

    final mensagem =
        TemplateService.processar(
      template:
          _templateSelecionado!.conteudo,
      analista: _analista,
      nome: _nomeController.text,
      empresa:
          _empresaController.text,
    );

    setState(() {
      _mensagemGerada = mensagem;
    });
  }

  @override
  Widget build(BuildContext context) {

    if (_loading) {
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
          'Cobrança Fácil',
        ),
        actions: [

          IconButton(
            icon: const Icon(
              Icons.history,
            ),
            tooltip: 'Histórico',
            onPressed: () async {

              final contato =
                  await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const HistoryScreen(),
                ),
              );

              if (contato == null) {
                return;
              }

              _telefoneController.text =
                  contato.telefone;

              _nomeController.text =
                  contato.nome;

              _empresaController.text =
                  contato.empresa;

              gerarMensagem();
            },
          ),

          IconButton(
            icon: const Icon(
              Icons.article,
            ),
            tooltip: 'Templates',
            onPressed: () async {

              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const TemplatesScreen(),
                ),
              );

              await carregarDados();
            },
          ),

          IconButton(
            icon: const Icon(
              Icons.settings,
            ),
            tooltip: 'Configurações',
            onPressed: () async {

              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const SettingsScreen(),
                ),
              );

              await carregarDados();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            TextField(
                controller: _telefoneController,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  PhoneInputFormatter(
                    defaultCountryCode: 'BR',
                  ),
                ],
                decoration: const InputDecoration(
                  labelText: 'Telefone',
                  hintText: '(11) 99999-9999',
                  border: OutlineInputBorder(),
                ),
              ),

            const SizedBox(height: 12),

            TextField(
              controller:
                  _nomeController,
              onChanged: (_) =>
                  gerarMensagem(),
              decoration:
                  const InputDecoration(
                labelText: 'Nome',
                hintText: 'Ex.: João Silva',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller:
                  _empresaController,
              onChanged: (_) =>
                  gerarMensagem(),
              decoration:
                  const InputDecoration(
                labelText: 'Empresa',
                hintText: 'Ex.: ABC LTDA',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField<
                TemplateMessage>(
              value:
                  _templateSelecionado,
              decoration:
                  const InputDecoration(
                labelText: 'Template',
                border:
                    OutlineInputBorder(),
              ),
              items: _templates
                  .map(
                    (template) =>
                        DropdownMenuItem(
                      value: template,
                      child: Text(
                        template.nome,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (template) {

                setState(() {
                  _templateSelecionado =
                      template;
                });

                gerarMensagem();
              },
            ),

            const SizedBox(height: 24),

            const Text(
              'Prévia da Mensagem',
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
                borderRadius: BorderRadius.circular(
                  12,
                ),
              ),
              child: SelectableText(
                _mensagemGerada,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {

                  await Clipboard.setData(
                    ClipboardData(
                      text: _mensagemGerada,
                    ),
                  );

                  if (!mounted) return;

                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Mensagem copiada!',
                      ),
                    ),
                  );
                },
                child: const Text(
                  'COPIAR MENSAGEM',
                ),
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: () async {

                    if (_telefoneController.text
                        .trim()
                        .isEmpty) {

                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Informe o telefone',
                          ),
                        ),
                      );

                      return;
                    }

                    await _historyRepository.inserir(
                      ContactHistory(
                        telefone:
                            _telefoneController.text,
                        nome:
                            _nomeController.text,
                        empresa:
                            _empresaController.text,
                        templateNome:
                            _templateSelecionado?.nome ?? '',
                        favorito: false,
                        criadoEm:
                            DateTime.now(),
                      )
                    );    

                    await WhatsAppService.abrirWhatsApp(
                      telefone:
                          _telefoneController.text,
                      mensagem:
                          _mensagemGerada,
                    );
                  },
                  child: const Text(
                    'ABRIR WHATSAPP',
                  ),
                )
            ),
          ],
        ),
      ),
    );
  }
}