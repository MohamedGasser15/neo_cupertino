import 'package:flutter/cupertino.dart';
import 'package:neo_cupertino/neo_cupertino.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LiquidGlassWidgets.initialize();
  runApp(const NeoCupertinoExampleApp());
}

class NeoCupertinoExampleApp extends StatelessWidget {
  const NeoCupertinoExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      theme: CupertinoThemeData(brightness: Brightness.light),
      home: QualityShowcasePage(),
    );
  }
}

class QualityShowcasePage extends StatelessWidget {
  const QualityShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xffe9edf4),
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Glass quality'),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const _Backdrop(),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      const Text(
                        'Choose a tier for each surface',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Use standard for most interactive UI and minimal '
                        'for dense or scrolling content. Keep premium for a '
                        'few static focal surfaces.',
                        style: TextStyle(fontSize: 15, height: 1.4),
                      ),
                      const SizedBox(height: 22),
                      for (final quality in [
                        GlassQuality.standard,
                        GlassQuality.minimal,
                      ]) ...[
                        _QualityCard(quality: quality),
                        const SizedBox(height: 12),
                      ],
                      const SizedBox(height: 12),
                      const Text(
                        'Backdrop groups work best for nearby, non-overlapping '
                        'surfaces over the same background.',
                        style: TextStyle(fontSize: 13, height: 1.4),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Static premium toolbar',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlassBackdropGroup(
                        child: Row(
                          children: const [
                            Expanded(
                              child: _ToolbarButton(
                                icon: CupertinoIcons.heart,
                                label: 'Save',
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: _ToolbarButton(
                                icon: CupertinoIcons.share,
                                label: 'Share',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QualityCard extends StatelessWidget {
  const _QualityCard({required this.quality});

  final GlassQuality quality;

  @override
  Widget build(BuildContext context) {
    final description = switch (quality) {
      GlassQuality.standard => 'Lightweight shader for everyday controls',
      GlassQuality.premium => 'Full shader pipeline for static highlights',
      GlassQuality.minimal => 'Fallback blur with no custom shader',
    };

    return GlassContainer(
      useOwnLayer: true,
      quality: quality,
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          const Icon(CupertinoIcons.sparkles, size: 24),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quality.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(description, style: const TextStyle(fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      useOwnLayer: true,
      quality: GlassQuality.premium,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _Backdrop extends StatelessWidget {
  const _Backdrop();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xfff7c9bf), Color(0xffcbdcff), Color(0xffc4eadc)],
        ),
      ),
    );
  }
}
