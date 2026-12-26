import 'links_stub.dart' if (dart.library.js_interop) 'links_web.dart';

/// Path of the CV inside the Flutter assets (see pubspec.yaml).
const cvAsset = 'assets/cv/Sharif_Shahriar_Hossain_CV.pdf';

/// Opens web links in a new tab synchronously (with Safari popup-blocker fallback),
/// and opens mailto: / tel: links directly.
void openLink(String url) => openUrlPlatform(url);

/// On Flutter web, assets are served under `assets/`, so the CV lives at
/// `assets/assets/cv/...` next to index.html.
void downloadCv() => downloadCvPlatform('assets/$cvAsset?v=5');
