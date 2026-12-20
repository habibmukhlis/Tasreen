import 'package:flutter_riverpod/legacy.dart';
import '../database/app_database.dart';
import '../database/seed/seed_data.dart';

/// State representation for the shared Live Root & Wazn Inspector
class InspectorSelectionState {
  final VocabularyItem? vocabularyItem;
  final ArabicRoot? root;
  final WaznPattern? pattern;
  final List<VocabularyItem> rootDerivatives;

  const InspectorSelectionState({
    this.vocabularyItem,
    this.root,
    this.pattern,
    this.rootDerivatives = const [],
  });

  /// Factory providing default initial state seeded with root_ktb
  /// ensuring backwards compatibility with existing UI tests.
  factory InspectorSelectionState.initial() {
    final rootSeed = SeedData.roots.first; // root_ktb
    final initialRoot = ArabicRoot(
      id: rootSeed.id,
      rootLetters: rootSeed.rootLetters,
      coreMeaningJson: rootSeed.coreMeaningJson,
      frequencyRank: rootSeed.frequencyRank,
    );
    final patternSeed = SeedData.patterns.firstWhere(
      (p) => p.id == 'wazn_mafal',
      orElse: () => SeedData.patterns.first,
    );
    final initialPattern = WaznPattern(
      id: patternSeed.id,
      patternNameArabic: patternSeed.patternNameArabic,
      transliteration: patternSeed.transliteration,
      patternType: patternSeed.patternType,
      slotTemplate: patternSeed.slotTemplate,
      semanticFunctionJson: patternSeed.semanticFunctionJson,
    );
    final derivatives = SeedData.vocabulary
        .where((v) => v.rootId == rootSeed.id)
        .map((v) => VocabularyItem(
              id: v.id,
              rootId: v.rootId,
              patternId: v.patternId,
              arabicVocalized: v.arabicVocalized,
              arabicUnvocalized: v.arabicUnvocalized,
              transliteration: v.transliteration,
              translationsJson: v.translationsJson,
              cognateFlagsJson: v.cognateFlagsJson,
              audioAssetPath: v.audioAssetPath,
            ))
        .toList();
    final vocab = derivatives.firstWhere(
      (v) => v.id == 'vocab_ktb_4',
      orElse: () => derivatives.first,
    );
    return InspectorSelectionState(
      vocabularyItem: vocab,
      root: initialRoot,
      pattern: initialPattern,
      rootDerivatives: derivatives,
    );
  }

  InspectorSelectionState copyWith({
    VocabularyItem? vocabularyItem,
    ArabicRoot? root,
    WaznPattern? pattern,
    List<VocabularyItem>? rootDerivatives,
  }) {
    return InspectorSelectionState(
      vocabularyItem: vocabularyItem ?? this.vocabularyItem,
      root: root ?? this.root,
      pattern: pattern ?? this.pattern,
      rootDerivatives: rootDerivatives ?? this.rootDerivatives,
    );
  }
}

/// Shared Riverpod state provider holding active vocabulary, root, and wazn pattern
final inspectorSelectionProvider =
    StateProvider<InspectorSelectionState>((ref) {
  return InspectorSelectionState.initial();
});

/// Async helper to load and update inspector selection from SQLite database
Future<void> updateInspectorSelection({
  required StateController<InspectorSelectionState> controller,
  required AppDatabase database,
  required String vocabId,
}) async {
  final vocab = await database.getVocabularyById(vocabId);
  if (vocab == null) return;
  final root = await database.getRootById(vocab.rootId);
  final patterns = await database.getAllPatterns();
  final pattern = vocab.patternId != null
      ? patterns.where((p) => p.id == vocab.patternId).firstOrNull
      : null;
  final derivatives = root != null
      ? await database.getVocabularyForRoot(root.id)
      : <VocabularyItem>[];

  controller.state = InspectorSelectionState(
    vocabularyItem: vocab,
    root: root,
    pattern: pattern,
    rootDerivatives: derivatives,
  );
}
