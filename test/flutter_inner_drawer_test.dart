import 'package:flutter_inner_drawer/inner_drawer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('the drawer follows a width change that keeps the orientation', (tester) async {
    const drawerKey = ValueKey('drawer');
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        home: InnerDrawer(
          leftChild: SizedBox.expand(key: drawerKey),
          scaffold: Scaffold(),
        ),
      ),
    );

    tester.view.physicalSize = const Size(360, 800);
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byKey(drawerKey)).width, 252);

    tester.view.physicalSize = const Size(850, 880);
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byKey(drawerKey)).width, 595);
  });
}
