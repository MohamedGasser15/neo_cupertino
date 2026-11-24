import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neo_cupertino/neo_cupertino.dart';

void main() {
  group('GlassQuality rendering policy', () {
    test('uses the documented shader tier for each quality', () {
      expect(GlassQuality.standard.usesLightweightShader, isTrue);
      expect(GlassQuality.standard.usesAnyShader, isTrue);
      expect(GlassQuality.premium.usesLightweightShader, isFalse);
      expect(GlassQuality.premium.usesAnyShader, isTrue);
      expect(GlassQuality.minimal.usesLightweightShader, isFalse);
      expect(GlassQuality.minimal.usesAnyShader, isFalse);
    });
  });

  testWidgets('backdrop groups share, isolate, and disable their keys', (
    tester,
  ) async {
    BackdropKey? outerKey;
    BackdropKey? joinedKey;
    BackdropKey? isolatedKey;
    BackdropKey? disabledKey;

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: GlassBackdropGroup(
          child: Builder(
            builder: (context) {
              outerKey = GlassBackdropGroup.keyOf(context);
              return Column(
                children: [
                  GlassBackdropGroup(
                    joinEnclosing: true,
                    child: Builder(
                      builder: (context) {
                        joinedKey = GlassBackdropGroup.keyOf(context);
                        return const SizedBox();
                      },
                    ),
                  ),
                  GlassBackdropGroup(
                    child: Builder(
                      builder: (context) {
                        isolatedKey = GlassBackdropGroup.keyOf(context);
                        return const SizedBox();
                      },
                    ),
                  ),
                  GlassBackdropGroup(
                    enabled: false,
                    child: Builder(
                      builder: (context) {
                        disabledKey = GlassBackdropGroup.keyOf(context);
                        return const SizedBox();
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );

    expect(outerKey, isNotNull);
    expect(joinedKey, same(outerKey));
    expect(isolatedKey, isNotNull);
    expect(isolatedKey, isNot(same(outerKey)));
    expect(disabledKey, isNull);
  });
}
