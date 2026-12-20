import 'package:flutter/material.dart';
import '../models/arabic_models.dart';
import '../widgets/kalaam_root_explorer.dart';
import '../services/gemini_roleplay_service.dart';

class SkillTreeHomeScreen extends StatefulWidget {
  final String appTitle;
  final NativeLanguage nativeLanguage;
  final int dailyStreak;
  final int totalXp;
  final TextDirection textDirection;
  final VoidCallback onToggleDirection;
  final VoidCallback onChangeLanguage;

  const SkillTreeHomeScreen({
    super.key,
    required this.appTitle,
    required this.nativeLanguage,
    required this.dailyStreak,
    required this.totalXp,
    required this.textDirection,
    required this.onToggleDirection,
    required this.onChangeLanguage,
  });

  @override
  State<SkillTreeHomeScreen> createState() => _SkillTreeHomeScreenState();
}

class _SkillTreeHomeScreenState extends State<SkillTreeHomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.appTitle),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.local_fire_department_rounded,
                  size: 18,
                  color: Color(0xFFEA580C),
                ),
                const SizedBox(width: 4),
                Text(
                  '${widget.dailyStreak}d',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFEA580C)),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.bolt_rounded,
                  size: 18,
                  color: Color(0xFFCA8A04),
                ),
                const SizedBox(width: 2),
                Text(
                  '${widget.totalXp} XP',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFCA8A04)),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Toggle RTL / LTR Directionality',
            onPressed: widget.onToggleDirection,
            icon: const Icon(Icons.swap_horiz_rounded),
          ),
          TextButton(
            onPressed: widget.onChangeLanguage,
            child: Text(widget.nativeLanguage.name.toUpperCase()),
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          GamifiedSkillTreeView(),
          KalaamRootExplorerWidget(),
          GeminiSpeakingRoleplayView(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.account_tree_outlined),
            selectedIcon: Icon(Icons.account_tree_rounded),
            label: 'Skill Tree',
          ),
          NavigationDestination(
            icon: Icon(Icons.hub_outlined),
            selectedIcon: Icon(Icons.hub_rounded),
            label: 'Root Explorer',
          ),
          NavigationDestination(
            icon: Icon(Icons.record_voice_over_outlined),
            selectedIcon: Icon(Icons.record_voice_over_rounded),
            label: 'AI Roleplay',
          ),
        ],
      ),
    );
  }
}

class GamifiedSkillTreeView extends StatelessWidget {
  const GamifiedSkillTreeView({super.key});

  @override
  Widget build(BuildContext context) {
    final units = [
      ('Unit 1: Shared Cognate Bridge', 'جِسْرُ الْمُفْرَدَاتِ', 1.0, true),
      ('Unit 2: Tri-Literal Root Morphology (K-T-B)', 'بِنْيَةُ الجُذُورِ الثُّلَاثِيَّةِ', 0.65, true),
      ('Unit 3: Throat & Uvular Makhārij (ق، ع، ح)', 'مَخَارِجُ الحُرُوفِ', 0.30, true),
      ('Unit 4: Al-Mutanabbi Bookshop Roleplay', 'حِوَارٌ فِي الْمَكْتَبَةِ', 0.0, false),
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(24),
      itemCount: units.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final (titleEn, titleAr, progress, unlocked) = units[index];
        return Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: unlocked ? const Color(0xFF0284C7) : const Color(0xFFE2E8F0),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        titleEn,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        titleAr,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(value: progress, minHeight: 8),
              ],
            ),
          ),
        );
      },
    );
  }
}
