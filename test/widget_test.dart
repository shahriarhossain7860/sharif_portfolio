import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sharif_portfolio/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Desktop: opening 2+ years intro, full CV content, and filter work with zero overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 200));

    // Verify immediate opening 2+ Years Experience intro overlay + 5 Live Apps & 1 pub.dev Package
    expect(find.text('YEARS'), findsOneWidget);
    expect(find.text('EXPERIENCE IN FLUTTER & FLAME'), findsOneWidget);
    expect(find.text('5 Live Apps'), findsWidgets);
    expect(find.text('1 pub.dev Package'), findsOneWidget);

    // Let intro finish cleanly (~2.3s)
    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pump(const Duration(milliseconds: 500));

    // Hero content & 2+ years experience badge + floating badges + KPIs
    expect(find.textContaining('2+ YEARS EXPERIENCE'), findsOneWidget);
    expect(find.text('Sharif Shahriar'), findsOneWidget);
    expect(find.text('Hossain.'), findsOneWidget);
    expect(find.text('1 Package'), findsOneWidget);
    expect(find.text('pub.dev Package'), findsOneWidget);

    // Open-Source Packages section from updated CV
    expect(find.text('Packages'), findsOneWidget);
    expect(find.text('realtime_orchestrator'), findsOneWidget);
    expect(find.text('flutter pub add realtime_orchestrator'), findsOneWidget);
    expect(find.text('View on pub.dev'), findsOneWidget);
    expect(find.text('GitHub Repo'), findsOneWidget);

    // Experience roles from updated CV
    expect(find.text('Focus IT Farm'), findsWidgets);
    expect(find.text('Oct 2026 – Dec 2026'), findsOneWidget);
    expect(find.text('Anirix Studio'), findsOneWidget);
    expect(find.text('Softvence Agency'), findsOneWidget);

    // All 5 projects from updated CV
    expect(find.text('Babol Bird Shoter'), findsOneWidget);
    expect(find.text('YL Seoul'), findsOneWidget);
    expect(find.text('HRlynx'), findsOneWidget);
    expect(find.text('The Focus Club'), findsOneWidget);
    expect(find.text('Prevailing Wage Timekeeper'), findsOneWidget);

    // Skills including new CV additions
    expect(find.text('Flame'), findsWidgets);
    expect(find.text('Development Skills'), findsOneWidget);
    expect(find.text('Payment Gateway Integration'), findsOneWidget);
    expect(find.text('App Publishing'), findsWidgets);

    // Education & Certificates
    expect(find.text('East West University'), findsOneWidget);
    expect(find.text('Govt. B. L. College, Khulna'), findsOneWidget);
    expect(find.text('Ostad'), findsOneWidget);

    // Contact details
    expect(find.text('shahriarhossain7860@gmail.com'), findsOneWidget);
    expect(find.text('01689-937331'), findsOneWidget);

    // Test interactive project filtering: tap "Games" chip
    final gamesChip = find.text('Games');
    await tester.ensureVisible(gamesChip);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(gamesChip);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Babol Bird Shoter'), findsOneWidget);
    expect(find.text('HRlynx'), findsNothing);

    // Restore all 5 projects
    await tester.tap(find.text('All Projects (5)'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('HRlynx'), findsOneWidget);

    expect(tester.takeException(), isNull);
  });

  testWidgets('Mobile (390x844): renders cleanly with zero layout overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 200));

    // Skip intro cleanly on mobile
    await tester.tap(find.text('Skip intro'));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
    expect(find.text('Babol Bird Shoter'), findsOneWidget);
    expect(find.text('realtime_orchestrator'), findsOneWidget);
    expect(find.text('1 Package'), findsOneWidget);
  });
}
