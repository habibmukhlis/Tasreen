import 'package:flutter/material.dart';
import '../../models/arabic_models.dart';
import '../theme/tarseen_theme.dart';

/// Opens an in-place modal sheet to switch the user's native bridge language
/// without sending them back to the Onboarding Diagnostic screen.
Future<void> showLanguagePickerSheet(
  BuildContext context, {
  required NativeLanguage currentLanguage,
  required ValueChanged<NativeLanguage> onSelected,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: TarseenColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetCtx) {
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: TarseenColors.line,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Icon(Icons.translate_rounded, color: TarseenColors.primary),
                  SizedBox(width: 8),
                  Text(
                    'App Language',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: TarseenColors.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                'Updates app menus and layout direction only. Does not change your course.',
                style: TextStyle(fontSize: 12, color: TarseenColors.ink2),
              ),
              const SizedBox(height: 12),
              for (final lang in NativeLanguage.values)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Material(
                    color: lang == currentLanguage
                        ? TarseenColors.primarySoft
                        : TarseenColors.surface2,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        Navigator.of(sheetCtx).pop();
                        onSelected(lang);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: lang == currentLanguage
                                ? TarseenColors.primary
                                : TarseenColors.line,
                          ),
                        ),
                        child: Row(
                          children: [
                            TarseenBadge(
                              label: lang.code.toUpperCase(),
                              background: TarseenColors.surface,
                              foreground: TarseenColors.ink,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                lang.displayName,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: TarseenColors.ink,
                                ),
                              ),
                            ),
                            if (lang == currentLanguage)
                              const Icon(
                                Icons.check_circle_rounded,
                                color: TarseenColors.primary,
                                size: 22,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );
}
