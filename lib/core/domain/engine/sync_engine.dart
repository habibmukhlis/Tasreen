import '../models/curriculum_models.dart';
import '../repositories/backend_repositories.dart';

/// Conflict-free delta synchronization engine:
/// - Append-only union (dedup by ID) for `fsrs_review_logs` & `user_xp_ledger`.
/// - Last-Write-Wins (updatedAtMs, tie-break by deviceId) for `user_fsrs_cards` & `user_quests`.
/// - Audio asset merge preserves device-local cached `localPath`.
class SyncEngine {
  final UserStateRepository userState;
  final AudioAssetRepository? audioRepo;

  const SyncEngine({
    required this.userState,
    this.audioRepo,
  });

  SyncBatch collectDirtyBatch({
    required String userId,
    required String deviceId,
  }) {
    return SyncBatch(
      userId: userId,
      deviceId: deviceId,
      dirtyCards:
          userState.getCardsForUser(userId).where((c) => !c.isSynced).toList(),
      dirtyLogs:
          userState.getReviewLogsForUser(userId).where((l) => !l.isSynced).toList(),
      dirtyXp:
          userState.getXpEntriesForUser(userId).where((e) => !e.isSynced).toList(),
      dirtyQuests:
          userState.getQuestsForUser(userId).where((q) => !q.isSynced).toList(),
    );
  }

  /// Marks every record in [batch] as synced once the remote push succeeds.
  void markBatchSynced(SyncBatch batch) {
    for (final card in batch.dirtyCards) {
      userState.upsertCard(card.copyWith(isSynced: true));
    }
    for (final log in batch.dirtyLogs) {
      userState.markReviewLogSynced(log.logId);
    }
    for (final entry in batch.dirtyXp) {
      userState.markXpEntrySynced(entry.id);
    }
    for (final quest in batch.dirtyQuests) {
      userState.upsertQuest(quest.copyWith(isSynced: true));
    }
  }

  bool _winsLww({
    required int incomingUpdatedAtMs,
    required String incomingDeviceId,
    required int currentUpdatedAtMs,
    required String currentDeviceId,
  }) {
    if (incomingUpdatedAtMs != currentUpdatedAtMs) {
      return incomingUpdatedAtMs > currentUpdatedAtMs;
    }
    return incomingDeviceId.compareTo(currentDeviceId) > 0;
  }

  SyncMergeSummary mergeRemoteDelta(SyncDelta delta) {
    var mergedCards = 0;
    var mergedLogs = 0;
    var mergedXp = 0;
    var mergedQuests = 0;
    var mergedAudio = 0;

    for (final incoming in delta.cards) {
      final current = userState.getCardById(incoming.cardId);
      if (current == null ||
          _winsLww(
            incomingUpdatedAtMs: incoming.updatedAtMs,
            incomingDeviceId: incoming.deviceId,
            currentUpdatedAtMs: current.updatedAtMs,
            currentDeviceId: current.deviceId,
          )) {
        userState.upsertCard(incoming.copyWith(isSynced: true));
        mergedCards++;
      }
    }

    for (final incoming in delta.logs) {
      userState.appendReviewLog(incoming.copyWith(isSynced: true));
      mergedLogs++;
    }

    for (final incoming in delta.xpEntries) {
      userState.appendXpEntry(incoming.copyWith(isSynced: true));
      mergedXp++;
    }

    for (final incoming in delta.quests) {
      final current = userState.getQuestById(incoming.id);
      if (current == null ||
          _winsLww(
            incomingUpdatedAtMs: incoming.updatedAtMs,
            incomingDeviceId: incoming.deviceId,
            currentUpdatedAtMs: current.updatedAtMs,
            currentDeviceId: current.deviceId,
          )) {
        userState.upsertQuest(incoming.copyWith(isSynced: true));
        mergedQuests++;
      }
    }

    final repo = audioRepo;
    if (repo != null) {
      for (final incoming in delta.audioAssets) {
        final current = repo.getAssetById(incoming.id);
        final shouldReplace = current == null ||
            (incoming.verifiedByHuman && !current.verifiedByHuman) ||
            incoming.updatedAtMs >= current.updatedAtMs;
        if (shouldReplace) {
          repo.upsertAudioAsset(
            incoming.copyWith(
              localPath: current?.localPath ?? incoming.localPath,
            ),
          );
          mergedAudio++;
        }
      }
    }

    return SyncMergeSummary(
      mergedCards: mergedCards,
      mergedLogs: mergedLogs,
      mergedXp: mergedXp,
      mergedQuests: mergedQuests,
      mergedAudioAssets: mergedAudio,
    );
  }

  Future<SyncMergeSummary> syncOnce({
    required String userId,
    required String deviceId,
    required SyncTransport transport,
    required int nowMs,
    String? cursor,
  }) async {
    final batch = collectDirtyBatch(userId: userId, deviceId: deviceId);
    if (!batch.isEmpty) {
      await transport.pushBatch(batch);
      markBatchSynced(batch);
      userState.setLastPushedAtMs(userId, nowMs);
    }

    final sinceMs = userState.getLastPulledAtMs(userId);
    final delta = await transport.pullDelta(
      userId: userId,
      sinceMs: sinceMs,
      cursor: cursor,
    );
    final merged = mergeRemoteDelta(delta);
    userState.setLastPulledAtMs(userId, delta.serverTimeMs);

    return SyncMergeSummary(
      pushedCards: batch.dirtyCards.length,
      pushedLogs: batch.dirtyLogs.length,
      pushedXp: batch.dirtyXp.length,
      pushedQuests: batch.dirtyQuests.length,
      mergedCards: merged.mergedCards,
      mergedLogs: merged.mergedLogs,
      mergedXp: merged.mergedXp,
      mergedQuests: merged.mergedQuests,
      mergedAudioAssets: merged.mergedAudioAssets,
    );
  }
}
