import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/arabic_models.dart';

class KalaamRootExplorerWidget extends StatefulWidget {
  const KalaamRootExplorerWidget({super.key});

  @override
  State<KalaamRootExplorerWidget> createState() => _KalaamRootExplorerWidgetState();
}

class _KalaamRootExplorerWidgetState extends State<KalaamRootExplorerWidget> {
  int _selectedDerivativeIndex = 0;

  static const _ktbRoot = TriliteralRootModel(
    id: 'ktb',
    letters: ['ك', 'ت', 'ب'],
    coreMeaning: 'Writing, Inscribing, Binding Thoughts',
    derivatives: [
      RootDerivativeNode(
        arabic: 'كَتَبَ',
        transliteration: 'Kataba',
        waznPattern: 'فَعَلَ (Faʿala)',
        roleLabel: 'Form I Past Verb',
        meaning: 'He wrote',
        exampleSentence: 'كَتَبَ الطَّالِبُ الدَّرْسَ',
        angleRadians: 0,
      ),
      RootDerivativeNode(
        arabic: 'كَاتِب',
        transliteration: 'Kātib',
        waznPattern: 'فَاعِل (Fāʿil)',
        roleLabel: 'Active Participle',
        meaning: 'Writer / Author',
        exampleSentence: 'هُوَ كَاتِبٌ مَشْهُورٌ',
        angleRadians: math.pi / 3,
      ),
      RootDerivativeNode(
        arabic: 'مَكْتُوب',
        transliteration: 'Maktūb',
        waznPattern: 'مَفْعُول (Mafʿūl)',
        roleLabel: 'Passive Participle',
        meaning: 'Written / Letter',
        exampleSentence: 'هَذَا مَكْتُوبٌ بِالْخَطِّ الْعَرَبِيِّ',
        angleRadians: 2 * math.pi / 3,
      ),
      RootDerivativeNode(
        arabic: 'مَكْتَب',
        transliteration: 'Maktab',
        waznPattern: 'مَفْعَل (Mafʿal)',
        roleLabel: 'Noun of Place',
        meaning: 'Office / Study Desk',
        exampleSentence: 'أَعْمَلُ فِي الْمَكْتَبِ',
        angleRadians: math.pi,
      ),
      RootDerivativeNode(
        arabic: 'مَكْتَبَة',
        transliteration: 'Maktabah',
        waznPattern: 'مَفْعَلَة (Mafʿalah)',
        roleLabel: 'Place of Abundance',
        meaning: 'Library / Bookstore',
        exampleSentence: 'زُرْنَا مَكْتَبَةَ بَغْدَادَ',
        angleRadians: 4 * math.pi / 3,
      ),
      RootDerivativeNode(
        arabic: 'كِتَاب',
        transliteration: 'Kitāb',
        waznPattern: 'فِعَال (Fiʿāl)',
        roleLabel: 'Concrete Noun',
        meaning: 'Book',
        exampleSentence: 'قَرَأْتُ كِتَابًا جَدِيدًا',
        angleRadians: 5 * math.pi / 3,
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final activeNode = _ktbRoot.derivatives[_selectedDerivativeIndex];
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              SizedBox(
                height: 380,
                width: 380,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(380, 380),
                      painter: _RootSpokePainter(
                        count: _ktbRoot.derivatives.length,
                        selectedIndex: _selectedDerivativeIndex,
                      ),
                    ),
                    // Center Tri-Literal Root Core (Forced RTL order)
                    Container(
                      width: 112,
                      height: 112,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF0F172A),
                        border: Border.all(color: const Color(0xFF0284C7), width: 3),
                      ),
                      alignment: Alignment.center,
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text(
                          _ktbRoot.letters.join(' · '),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    // Orbiting Morphological Derivative Nodes
                    ...List.generate(_ktbRoot.derivatives.length, (i) {
                      final node = _ktbRoot.derivatives[i];
                      const radius = 140.0;
                      final dx = radius * math.cos(node.angleRadians);
                      final dy = radius * math.sin(node.angleRadians);
                      final isSelected = i == _selectedDerivativeIndex;
                      return Transform.translate(
                        offset: Offset(dx, dy),
                        child: InkWell(
                          onTap: () => setState(() => _selectedDerivativeIndex = i),
                          borderRadius: BorderRadius.circular(40),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFF0284C7) : Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: isSelected ? const Color(0xFF0284C7) : const Color(0xFFCBD5E1),
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Text(
                                    node.arabic,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected ? Colors.white : const Color(0xFF0F172A),
                                    ),
                                  ),
                                ),
                                Text(
                                  node.transliteration,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: isSelected ? Colors.white70 : const Color(0xFF475569),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${activeNode.arabic} (${activeNode.transliteration}) — ${activeNode.meaning}',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text('Morphological Template (Wazn): ${activeNode.waznPattern} · ${activeNode.roleLabel}'),
                      const SizedBox(height: 8),
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text(
                          activeNode.exampleSentence,
                          style: const TextStyle(fontSize: 18, color: Color(0xFF0284C7)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RootSpokePainter extends CustomPainter {
  final int count;
  final int selectedIndex;

  const _RootSpokePainter({required this.count, required this.selectedIndex});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const radius = 140.0;

    final orbitPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(center, radius, orbitPaint);

    for (var i = 0; i < count; i++) {
      final angle = (2 * math.pi * i) / count;
      final end = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      final spokePaint = Paint()
        ..color = i == selectedIndex ? const Color(0xFF0284C7) : const Color(0xFFCBD5E1)
        ..strokeWidth = i == selectedIndex ? 2.5 : 1.2;
      canvas.drawLine(center, end, spokePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _RootSpokePainter oldDelegate) =>
      oldDelegate.selectedIndex != selectedIndex;
}
