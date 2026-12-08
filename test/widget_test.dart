import 'package:flutter_test/flutter_test.dart';

import 'package:canvas_1010/main.dart';

void main() {
  testWidgets('CanvasApp menampilkan teks Canvas 1010', (tester) async {
    await tester.pumpWidget(const CanvasApp());

    expect(find.text('Canvas 1010'), findsOneWidget);
  });
}
