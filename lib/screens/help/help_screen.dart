import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
   HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ajuda',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [
                        Icon(
                          Icons.play_circle_outline,
                          color: Colors.green.shade700,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Como Utilizar',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      '1. Configure seu nome em Configurações.',
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      '2. Crie seus templates personalizados.',
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      '3. Preencha os dados do contato.',
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      '4. Selecione um template ou utilize Mensagem Livre.',
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      '5. Copie a mensagem ou envie diretamente para o WhatsApp.',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [
                        Icon(
                          Icons.code,
                          color: Colors.blue.shade700,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Variáveis dos Templates',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      '{USUARIO}',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const Text(
                      'Nome informado nas Configurações.',
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      '{NOME}',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const Text(
                      'Nome do contato.',
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      '{EMPRESA}',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const Text(
                      'Empresa do contato.',
                    ),
                    const SizedBox(height: 16),

                    const Divider(),

                    const SizedBox(height: 16),

                    const Text(
                      'Compatibilidade',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Os novos templates devem utilizar a variável {USUARIO}.',
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'A variável {ANALISTA} continua funcionando para manter compatibilidade com versões anteriores do aplicativo.',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [
                        Icon(
                          Icons.edit_note,
                          color: Colors.orange,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Mensagem Livre',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Utilize a opção "Mensagem Livre" para escrever mensagens personalizadas sem utilizar um template salvo.',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [
                        Icon(
                          Icons.description,
                          color: Colors.green.shade700,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Exemplo de Template',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Template:',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Color(0xFFF5F5F5),
                        borderRadius:
                            BorderRadius.circular(
                          8,
                        ),
                      ),
                      child: const Text(
                        'Olá {NOME},\n\n'
                        'Meu nome é {USUARIO}.\n\n'
                        'Gostaria de falar sobre a empresa {EMPRESA}.',
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Resultado:',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Color(0xFFE7FFDB),
                        borderRadius:
                            BorderRadius.circular(
                          8,
                        ),
                      ),
                      child: const Text(
                        'Olá João,\n\n'
                        'Meu nome é José.\n\n'
                        'Gostaria de falar sobre a empresa ABC LTDA.',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [
                        Icon(
                          Icons.backup,
                          color: Colors.purple,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Backup',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Exportar Templates',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const Text(
                      'Gera um arquivo JSON para backup dos seus templates.',
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Importar Templates',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const Text(
                      'Permite restaurar templates exportados anteriormente.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}