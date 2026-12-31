// Hover must be visible: painted over the widget, not hidden behind its
// background.
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_app/shared/widgets/buttons/named_buttons.dart';
import 'package:pos_app/shared/widgets/hover/hover.dart';
import 'package:pos_app/shared/widgets/inputs/app_dropdown.dart';

void main() {
  double tint(WidgetTester t, Finder host) {
    final box = t.widget<AnimatedContainer>(find.descendant(of: host, matching: find.byType(AnimatedContainer)).first);
    return (box.foregroundDecoration! as BoxDecoration).color!.a;
  }

  testWidgets('Tab skips the small clear button inside a field', (t) async {
    final a = FocusNode(), b = FocusNode();
    addTearDown(a.dispose);
    addTearDown(b.dispose);
    await t.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Column(children: [
          TextField(focusNode: a),
          HoverTap(tabStop: false, onTap: () {}, child: const Text('x')),
          TextField(focusNode: b),
        ]),
      ),
    ));
    a.requestFocus();
    await t.pump();
    await t.sendKeyEvent(LogicalKeyboardKey.tab);
    await t.pump();
    expect(b.hasFocus, isTrue);
  });

  testWidgets('buttons and dropdowns tint under the mouse; disabled ones do not', (t) async {
    await t.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Column(children: [
          PrimaryButton(label: 'Go', onPressed: () {}),
          const PrimaryButton(label: 'Off', onPressed: null),
          AppDropdown<String>(label: 'Type', items: const ['a'], itemLabel: (x) => x, value: 'a', onChanged: (_) {}),
        ]),
      ),
    ));
    final mouse = await t.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(790, 590));
    final go = find.widgetWithText(PrimaryButton, 'Go'), off = find.widgetWithText(PrimaryButton, 'Off');
    final drop = find.byType(HoverTint);
    expect([tint(t, go), tint(t, off), tint(t, drop)], [0, 0, 0]);
    for (final (f, shows) in [(go, true), (off, false), (drop, true)]) {
      await mouse.moveTo(t.getCenter(f));
      await t.pumpAndSettle();
      expect(tint(t, f) > 0, shows, reason: '$f');
    }
    expect(tint(t, go), 0, reason: 'fades again when the mouse leaves');
  });
}
