import 'package:url_launcher/url_launcher.dart';

class WhatsAppService {

  static Future<void> abrirWhatsApp({
    required String telefone,
    required String mensagem,
  }) async {

    final numero =
        telefone.replaceAll(
      RegExp(r'[^0-9]'),
      '',
    );

    final uri = Uri.parse(
      'https://wa.me/55$numero?text=${Uri.encodeComponent(mensagem)}',
    );

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }
}