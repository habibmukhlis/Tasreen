import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/tarseen_providers.dart';
import '../../../core/theme/tarseen_theme.dart';
import '../../../models/arabic_models.dart';

/// More Menu & Settings view for Tarseen (`com.alhaq.tarseen`).
///
/// Surfaces bridge language controls, RTL mirroring, Hafiz local voice adapter
/// profiles per language/register, and offline audio queue telemetry.
class MoreSettingsView extends ConsumerWidget {
  final NativeLanguage bridgeLanguage;
  final VoidCallback onChangeBridgeLanguage;
  final VoidCallback onToggleDirection;

  const MoreSettingsView({
    super.key,
    required this.bridgeLanguage,
    required this.onChangeBridgeLanguage,
    required this.onToggleDirection,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final store = ref.watch(backendStoreProvider);
    final sessionState = ref.watch(tarseenSessionStateProvider);
    final languages = store.getAllLanguages();
    final downloadQueue = store.getDownloadQueue();
    final pendingSynthesis = store.getPendingSynthesisJobs();

    final voiceProfiles = [
      for (final reg in [
        'ar-quranic',
        'ar-msa',
        'ar-levantine',
        'fa-spoken',
        'prs-spoken',
        'ps-spoken',
      ])
        ...store.getVoiceProfilesForRegister(reg),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 840),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Brand & Package Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: TarseenColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: TarseenColors.line),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: TarseenColors.primary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'T',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tarseen · ترصين',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const Text(
                            'com.alhaq.tarseen · Offline-First Multilingual Learning',
                            style: TextStyle(
                              fontSize: 12,
                              color: TarseenColors.ink2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TarseenBadge(
                      label: '${languages.length} Languages',
                      background: TarseenColors.primarySoft,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Preferences Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: TarseenColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: TarseenColors.line),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Language & Layout Preferences',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: TarseenColors.ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.translate_rounded,
                          color: TarseenColors.primary),
                      title: const Text('Native Bridge Language'),
                      subtitle: Text(bridgeLanguage.displayName),
                      trailing: TactileButton(
                        label: 'Change',
                        variant: TactileButtonVariant.secondary,
                        onPressed: onChangeBridgeLanguage,
                      ),
                    ),
                    const Divider(color: TarseenColors.line),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.swap_horiz_rounded,
                          color: TarseenColors.primary),
                      title: const Text('Toggle RTL / LTR Layout Mirroring'),
                      subtitle: const Text(
                        'Override paragraph and chrome direction independently',
                      ),
                      trailing: TactileButton(
                        label: 'Flip',
                        variant: TactileButtonVariant.secondary,
                        onPressed: onToggleDirection,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Offline Voice Adapters Card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: TarseenColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: TarseenColors.line),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.graphic_eq_rounded,
                            color: TarseenColors.primary),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Local Voice Adapters & Offline Audio Packs',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: TarseenColors.ink,
                            ),
                          ),
                        ),
                        TarseenBadge(
                          label: '${downloadQueue.length} queued',
                          background: TarseenColors.surface2,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Active Course: ${sessionState.activeCourseId} · Pending batch TTS jobs: ${pendingSynthesis.length}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: TarseenColors.ink2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    for (final vp in voiceProfiles)
                      Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: TarseenColors.surface2,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${vp.registerId} · ${vp.speakerName}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: TarseenColors.ink,
                                    ),
                                  ),
                                  Text(
                                    vp.modelVersion,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: TarseenColors.ink2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            TarseenBadge(
                              label: vp.isLocalAdapter ? 'Local Adapter' : 'Cloud',
                              background: TarseenColors.primarySoft,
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
      ),
    );
  }
}
