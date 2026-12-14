import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_scanner/main.dart';

void main() {
  testWidgets('the app opens on the splash screen with its logo', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.byType(SvgPicture), findsOneWidget);
    expect(find.text('QR Code Sanner'), findsOneWidget);

    // Tear the tree down before the 2s splash timer fires: the next screen
    // starts the camera, which is not available in a widget test.
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
