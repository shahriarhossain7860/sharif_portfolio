import 'package:web/web.dart' as web;

/// Opens external URLs synchronously inside the user gesture turn so macOS / iOS
/// Safari does not block them as async popups. If a strict browser popup blocker
/// still blocks `window.open('_blank')`, falls back immediately to same-tab
/// navigation so clicks never silently fail.
void openUrlPlatform(String url) {
  final uri = Uri.parse(url);
  final isWeb = uri.scheme == 'http' || uri.scheme == 'https';

  if (!isWeb) {
    // mailto: / tel: links open cleanly via same-window anchor click.
    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..style.display = 'none';
    web.document.body?.append(anchor);
    anchor.click();
    anchor.remove();
    return;
  }

  // Note: Omit 'noopener' in windowFeatures because the HTML spec requires
  // window.open(..., 'noopener') to return null even on success; instead clear
  // opened.opener right after opening.
  final opened = web.window.open(url, '_blank');
  if (opened != null) {
    try {
      opened.opener = null;
    } catch (_) {}
    return;
  }

  // Popup blocker blocked the new tab — navigate in current tab so the link
  // still opens reliably on Safari (macOS / iOS).
  web.window.location.assign(url);
}

/// Opens/downloads the bundled CV PDF synchronously within the click gesture.
void downloadCvPlatform(String relativeAssetUrl) {
  final fullUrl = Uri.base.resolve(relativeAssetUrl).toString();

  final opened = web.window.open(fullUrl, '_blank');
  if (opened != null) {
    try {
      opened.opener = null;
    } catch (_) {}
    return;
  }

  // Fallback for Safari strict popup blocking: open PDF directly in current tab
  // (Safari's built-in PDF viewer renders it immediately with a Download button).
  web.window.location.assign(fullUrl);
}
