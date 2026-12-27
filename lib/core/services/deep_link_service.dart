import 'package:home_widget/home_widget.dart';

class AyahDeepLink {
  final int surahId;
  final int ayahNumber;
  const AyahDeepLink({required this.surahId, required this.ayahNumber});
}

class DeepLinkService {
  /// Widget tıklandığında gelen kuranisiginda://ayah/{surahId}/{ayahNumber} URI'sini ayrıştırır.
  static AyahDeepLink? parseUri(Uri? uri) {
    if (uri == null) return null;
    if (uri.scheme != 'kuranisiginda' || uri.host != 'ayah') return null;
    final segments = uri.pathSegments;
    if (segments.length < 2) return null;
    final surahId = int.tryParse(segments[0]);
    final ayahNumber = int.tryParse(segments[1]);
    if (surahId == null || ayahNumber == null) return null;
    return AyahDeepLink(surahId: surahId, ayahNumber: ayahNumber);
  }

  /// Uygulama widget üzerinden ilk kez açıldığında gelen linki okur.
  static Future<AyahDeepLink?> getInitialWidgetLink() async {
    final uri = await HomeWidget.initiallyLaunchedFromHomeWidget();
    return parseUri(uri);
  }

  /// Uygulama arka plandayken widget'a tıklandığında dinler.
  static Stream<AyahDeepLink> get onWidgetClick =>
      HomeWidget.widgetClicked.map(parseUri).where((e) => e != null).cast<AyahDeepLink>();
}
