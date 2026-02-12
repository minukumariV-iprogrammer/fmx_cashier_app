import 'package:url_launcher/url_launcher.dart';

mixin DialPadLauncher {
  Future<void> openDialPad(String phoneNumber) async {
    final dialUri = Uri(scheme: 'tel', path: phoneNumber);
    if (!await launchUrl(dialUri)) {
      throw 'Could not launch dialer';
    }
  }

  /// Opens WhatsApp chat with a specific phone number.
  /// The phone number should include the country code (e.g., "919876543210").
  Future<void> openWhatsAppChat(String phoneNumber) async {
    final Uri appUri = Uri.parse('whatsapp://send?phone=$phoneNumber');
    final Uri webUri = Uri.parse('https://wa.me/$phoneNumber');

    if (await canLaunchUrl(appUri)) {
      await launchUrl(appUri, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    }
  }
  /// Opens Google Maps with directions from the current location to a destination.
  /// [destinationQuery] can be an address or coordinates (e.g., "Eiffel Tower" or "48.8584,2.2945").
  Future<void> openGoogleMapsDirections(String mapUrl) async {
    final Uri uri = Uri.parse(mapUrl);

    if (await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
          throw 'Could not open Google Maps. Make sure the app is installed.';
    }
  }

  /// Opens an Instagram profile by username.
  /// [username] is the Instagram username (e.g., "instagram").
  Future<void> openInstagramProfile(String profileUrl) async {
    try {
      // Extract username from full URL
      final Uri uri = Uri.parse(profileUrl);
      final String username = uri.pathSegments.length != 0 ? uri.pathSegments.first : "";

      final Uri appUri = Uri.parse('instagram://user?username=$username');
      final Uri webUri = Uri.parse(profileUrl);

      // If Instagram app is installed → open app
      if (await canLaunchUrl(appUri)) {
        await launchUrl(
          appUri,
          mode: LaunchMode.externalApplication,
        );
      } else {
        // Otherwise → open web
        await launchUrl(
          webUri,
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      throw 'Could not open Instagram profile';
    }
  }


  /// Opens a Facebook page by its ID or username.
  /// [pageIdentifier] can be the page ID or username (e.g., "facebook" or "100064506509747").
  Future<void> openFacebookPage(String pageIdentifier) async {
    final facebookUri = Uri.parse('fb://page/$pageIdentifier');
    final fbWebUri = Uri.parse('$pageIdentifier?locale=en_US');


    try {
      if (await canLaunchUrl(facebookUri)) {
        await launchUrl(
          facebookUri,
          mode: LaunchMode.externalApplication,
        );
      } else {
        // Fallback to Web
        await launchUrl(
          fbWebUri,
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      throw 'Could not open Facebook page';
    }
  }
}