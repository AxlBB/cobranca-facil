import 'package:flutter/material.dart';

import '../../models/app_settings.dart';
import '../../repositories/settings_repository.dart';
import '../about/about_screen.dart';
import '../help/help_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {

  final _repository =
      SettingsRepository();

  final _controller =
      TextEditingController();

  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {

    final AppSettings settings =
        await _repository.obter();

    _controller.text =
        settings.nomeAnalista;

    setState(() {
      _loading = false;
    });
  }

  Future<void> _salvar() async {

    await _repository.salvarAnalista(
      _controller.text.trim(),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Configuração salva com sucesso!',
        ),
      ),
    );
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
          'Configurações',
        ),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [

            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                  16,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                              Colors.green.shade100,
                          child: Icon(
                            Icons.person,
                            color:
                                Colors.green.shade800,
                          ),
                        ),

                        const SizedBox(width: 12),

                        const Text(
                          'Dados do Usuário',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    TextField(
                      controller:
                          _controller,
                      decoration:
                          const InputDecoration(
                        labelText:
                            'Nome do Usuário',
                        hintText:
                            'Informe seu nome',
                        border:
                            OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    SizedBox(
                      width:
                          double.infinity,
                      child:
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(
                                double.infinity,
                                50,
                              ),
                            ),
                            onPressed: _salvar,
                        icon: const Icon(
                          Icons.save,
                        ),
                        label:
                            const Text(
                          'SALVAR',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            Card(
              elevation: 3,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      Colors.blue.shade100,
                  child: Icon(
                    Icons.info_outline,
                    color:
                        Colors.blue.shade800,
                  ),
                ),
                title: const Text(
                  'Sobre',
                ),
                subtitle: const Text(
                  'Informações do aplicativo',
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const AboutScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(
  height: 16,
            ),

            Card(
              elevation: 3,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      Colors.orange.shade100,
                  child: Icon(
                    Icons.help_outline,
                    color:
                        Colors.orange.shade800,
                  ),
                ),
                title: const Text(
                  'Ajuda',
                ),
                subtitle: const Text(
                  'Como utilizar o aplicativo',
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return  HelpScreen();
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}