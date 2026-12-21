import '../models/curriculum_models.dart';
import '../repositories/backend_repositories.dart';
import 'hash_utils.dart';

/// Three-tier offline-first audio resolver:
/// 1) Local cached file -> play immediately
/// 2) Remote CDN clip   -> stream + enqueue offline download
/// 3) Missing clip      -> enqueue batch TTS synthesis job (never synthesize live in UI loop)
class AudioResolver {
  final CurriculumRepository curriculum;
  final AudioAssetRepository audioRepo;

  const AudioResolver({
    required this.curriculum,
    required this.audioRepo,
  });

  AudioResolutionResult resolveAudio({
    required String lexemeId,
    required String voiceProfileId,
    required int nowMs,
    String? unitId,
    int priority = 10,
  }) {
    final lexeme = curriculum.getLexeme(lexemeId);
    if (lexeme == null) {
      throw StateError('Unknown lexemeId: $lexemeId');
    }

    final textHash = computeAudioTextHash(
      voiceProfileId: voiceProfileId,
      registerId: lexeme.registerId,
      vocalizedText: lexeme.vocalizedForm,
    );

    final asset = audioRepo.getAssetByHash(textHash) ??
        audioRepo.getAssetByLexemeAndProfile(lexemeId, voiceProfileId);

    if (asset != null && asset.localPath != null && asset.localPath!.isNotEmpty) {
      return AudioResolutionResult(
        kind: AudioResolutionKind.localReady,
        lexemeId: lexemeId,
        voiceProfileId: voiceProfileId,
        textHash: textHash,
        localPath: asset.localPath,
        remoteUrl: asset.remoteUrl,
        assetId: asset.id,
      );
    }

    if (asset != null && asset.remoteUrl != null && asset.remoteUrl!.isNotEmpty) {
      final existing = audioRepo.getDownloadItem(asset.id);
      if (existing == null || existing.status == AudioDownloadStatus.failed) {
        audioRepo.upsertDownloadItem(
          AudioDownloadItem(
            assetId: asset.id,
            unitId: unitId,
            priority: priority,
            status: AudioDownloadStatus.pending,
            retryCount: existing?.retryCount ?? 0,
            updatedAtMs: nowMs,
          ),
        );
      } else if (priority > existing.priority) {
        audioRepo.upsertDownloadItem(
          existing.copyWith(priority: priority, updatedAtMs: nowMs),
        );
      }

      return AudioResolutionResult(
        kind: AudioResolutionKind.remoteStreamAndQueued,
        lexemeId: lexemeId,
        voiceProfileId: voiceProfileId,
        textHash: textHash,
        remoteUrl: asset.remoteUrl,
        assetId: asset.id,
      );
    }

    audioRepo.enqueueSynthesisJob(
      TtsSynthesisJob(
        textHash: textHash,
        lexemeId: lexemeId,
        registerId: lexeme.registerId,
        voiceProfileId: voiceProfileId,
        vocalizedText: lexeme.vocalizedForm,
        requestedAtMs: nowMs,
      ),
    );

    return AudioResolutionResult(
      kind: AudioResolutionKind.missingNeedsSynthesis,
      lexemeId: lexemeId,
      voiceProfileId: voiceProfileId,
      textHash: textHash,
    );
  }

  /// Plans offline prefetch downloads for every audio-bearing lexeme referenced in a unit.
  List<AudioResolutionResult> planUnitAudioPack({
    required String unitId,
    required String voiceProfileId,
    required int nowMs,
    int priority = 5,
  }) {
    final lessons = curriculum.getLessonsForUnit(unitId);
    final seenLexemes = <String>{};
    final results = <AudioResolutionResult>[];

    for (final lesson in lessons) {
      for (final step in curriculum.getStepsForLesson(lesson.id)) {
        final rawIds = step.payload['lexeme_ids'];
        if (rawIds is List) {
          for (final id in rawIds) {
            if (id is String && seenLexemes.add(id)) {
              results.add(
                resolveAudio(
                  lexemeId: id,
                  voiceProfileId: voiceProfileId,
                  nowMs: nowMs,
                  unitId: unitId,
                  priority: priority,
                ),
              );
            }
          }
        }
      }
    }
    return results;
  }

  /// Tracks download failures and flips status to failed once maxRetries is reached.
  AudioDownloadItem recordDownloadFailure({
    required String assetId,
    required String errorMessage,
    required int nowMs,
    int maxRetries = 3,
  }) {
    final current = audioRepo.getDownloadItem(assetId) ??
        AudioDownloadItem(assetId: assetId, updatedAtMs: nowMs);
    final nextRetries = current.retryCount + 1;
    final nextStatus = nextRetries >= maxRetries
        ? AudioDownloadStatus.failed
        : AudioDownloadStatus.pending;
    final updated = current.copyWith(
      retryCount: nextRetries,
      status: nextStatus,
      lastError: errorMessage,
      updatedAtMs: nowMs,
    );
    audioRepo.upsertDownloadItem(updated);
    return updated;
  }
}
