import 'package:url_launcher/url_launcher.dart';

Future<void> sendEmail(String email) async {
  final mailtoUrl = Uri.parse('mailto:$email');

  if (await canLaunchUrl(mailtoUrl)) {
    await launchUrl(mailtoUrl);
  }
}

Future<void> openWhatsApp({String? phoneNumber, String? message}) async {
  String url;

  if (phoneNumber != null) {
    // Open chat with specific number
    final encodedMessage = message != null ? Uri.encodeComponent(message) : '';
    url = 'https://wa.me/$phoneNumber${message != null ? '?text=$encodedMessage' : ''}';
  } else {
    // Just open WhatsApp
    url = 'https://wa.me/';
  }

  final whatsappUrl = Uri.parse(url);

  if (await canLaunchUrl(whatsappUrl)) {
    await launchUrl(whatsappUrl);
  }
}

Future<void> launchLink({String? url}) async {
  String instagramUrl;

  if (url != null) {
    instagramUrl = url;
  } else {
    instagramUrl = '';
  }

  final uri = Uri.parse(instagramUrl);

  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}