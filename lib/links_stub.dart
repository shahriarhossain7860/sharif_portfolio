import 'package:url_launcher/url_launcher.dart';

void openUrlPlatform(String url) {
  final uri = Uri.parse(url);
  final isWeb = uri.scheme == 'http' || uri.scheme == 'https';
  launchUrl(uri, webOnlyWindowName: isWeb ? '_blank' : '_self');
}

void downloadCvPlatform(String relativeAssetUrl) {
  final uri = Uri.base.resolve(relativeAssetUrl);
  launchUrl(uri, webOnlyWindowName: '_blank');
}
