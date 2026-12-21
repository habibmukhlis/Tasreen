import '../models/curriculum_models.dart';
import '../repositories/backend_repositories.dart';

/// Minimal PostgREST / Supabase gateway abstraction so the domain layer stays
/// dependency-free and unit-testable without importing `supabase_flutter`.
abstract class SupabaseRestGateway {
  Future<void> upsertRows({
    required String table,
    required List<Map<String, dynamic>> rows,
    required String onConflict,
    bool ignoreDuplicates = false,
  });

  Future<List<Map<String, dynamic>>> fetchRowsSince({
    required String table,
    required String timestampColumn,
    required int sinceMs,
    String? userId,
    String? cursor,
  });

  Future<int> serverTimeMs();
}

/// Concrete [SyncTransport] mapping domain models to the Supabase v2 Postgres schema.
///
/// Matches `supabase/migrations/20261221000001_backend_v2_schema.sql`:
/// - `user_fsrs_cards` & `user_quests`: LWW upsert on primary key.
/// - `fsrs_review_logs` & `user_xp_ledger`: idempotent insert (`ignoreDuplicates: true`).
/// - `audio_assets`: pulled without overwriting device-local `localPath` (handled by [SyncEngine]).
class SupabaseSyncTransport implements SyncTransport {
  final SupabaseRestGateway gateway;

  const SupabaseSyncTransport({required this.gateway});

  static const _cardsTable = 'user_fsrs_cards';
  static const _logsTable = 'fsrs_review_logs';
  static const _xpTable = 'user_xp_ledger';
  static const _questsTable = 'user_quests';
  static const _audioTable = 'audio_assets';

  @override
  Future<void> pushBatch(SyncBatch batch) async {
    if (batch.dirtyCards.isNotEmpty) {
      await gateway.upsertRows(
        table: _cardsTable,
        onConflict: 'card_id',
        rows: batch.dirtyCards.map(_cardToRow).toList(),
      );
    }
    if (batch.dirtyLogs.isNotEmpty) {
      await gateway.upsertRows(
        table: _logsTable,
        onConflict: 'log_id',
        ignoreDuplicates: true,
        rows: batch.dirtyLogs.map(_logToRow).toList(),
      );
    }
    if (batch.dirtyXp.isNotEmpty) {
      await gateway.upsertRows(
        table: _xpTable,
        onConflict: 'id',
        ignoreDuplicates: true,
        rows: batch.dirtyXp.map(_xpToRow).toList(),
      );
    }
    if (batch.dirtyQuests.isNotEmpty) {
      await gateway.upsertRows(
        table: _questsTable,
        onConflict: 'id',
        rows: batch.dirtyQuests.map(_questToRow).toList(),
      );
    }
  }

  @override
  Future<SyncDelta> pullDelta({
    required String userId,
    required int sinceMs,
    String? cursor,
  }) async {
    final results = await Future.wait([
      gateway.fetchRowsSince(
        table: _cardsTable,
        timestampColumn: 'updated_at_ms',
        sinceMs: sinceMs,
        userId: userId,
        cursor: cursor,
      ),
      gateway.fetchRowsSince(
        table: _logsTable,
        timestampColumn: 'reviewed_at_ms',
        sinceMs: sinceMs,
        userId: userId,
        cursor: cursor,
      ),
      gateway.fetchRowsSince(
        table: _xpTable,
        timestampColumn: 'earned_at_ms',
        sinceMs: sinceMs,
        userId: userId,
        cursor: cursor,
      ),
      gateway.fetchRowsSince(
        table: _questsTable,
        timestampColumn: 'updated_at_ms',
        sinceMs: sinceMs,
        userId: userId,
        cursor: cursor,
      ),
      gateway.fetchRowsSince(
        table: _audioTable,
        timestampColumn: 'updated_at_ms',
        sinceMs: sinceMs,
        cursor: cursor,
      ),
    ]);
    final serverMs = await gateway.serverTimeMs();

    return SyncDelta(
      serverTimeMs: serverMs,
      cards: results[0].map(_cardFromRow).toList(),
      logs: results[1].map(_logFromRow).toList(),
      xpEntries: results[2].map(_xpFromRow).toList(),
      quests: results[3].map(_questFromRow).toList(),
      audioAssets: results[4].map(AudioAssetRecord.fromJson).toList(),
    );
  }

  static Map<String, dynamic> _cardToRow(FsrsCardState c) => {
        'card_id': c.cardId,
        'user_id': c.userId,
        'lexeme_id': c.lexemeId,
        'register_id': c.registerId,
        'stability': c.stability,
        'difficulty': c.difficulty,
        'elapsed_days': c.elapsedDays,
        'scheduled_days': c.scheduledDays,
        'reps': c.reps,
        'lapses': c.lapses,
        'phase': c.phase.slug,
        'due_at_ms': c.dueAtMs,
        'last_reviewed_at_ms': c.lastReviewedAtMs,
        'updated_at_ms': c.updatedAtMs,
        'device_id': c.deviceId,
      };

  static FsrsCardState _cardFromRow(Map<String, dynamic> row) => FsrsCardState(
        cardId: row['card_id'] as String,
        userId: row['user_id'] as String,
        lexemeId: row['lexeme_id'] as String,
        registerId: row['register_id'] as String,
        stability: (row['stability'] as num?)?.toDouble() ?? 0.0,
        difficulty: (row['difficulty'] as num?)?.toDouble() ?? 5.0,
        elapsedDays: (row['elapsed_days'] as int?) ?? 0,
        scheduledDays: (row['scheduled_days'] as int?) ?? 0,
        reps: (row['reps'] as int?) ?? 0,
        lapses: (row['lapses'] as int?) ?? 0,
        phase: _phaseFromSlug((row['phase'] as String?) ?? 'new'),
        dueAtMs: (row['due_at_ms'] as int?) ?? 0,
        lastReviewedAtMs: (row['last_reviewed_at_ms'] as int?) ?? 0,
        updatedAtMs: (row['updated_at_ms'] as int?) ?? 0,
        deviceId: row['device_id'] as String,
        isSynced: true,
      );

  static Map<String, dynamic> _logToRow(FsrsReviewLogEntry l) => {
        'log_id': l.logId,
        'card_id': l.cardId,
        'user_id': l.userId,
        'rating': l.rating.value,
        'reviewed_at_ms': l.reviewedAtMs,
        'duration_ms': l.durationMs,
        'device_id': l.deviceId,
      };

  static FsrsReviewLogEntry _logFromRow(Map<String, dynamic> row) =>
      FsrsReviewLogEntry(
        logId: row['log_id'] as String,
        cardId: row['card_id'] as String,
        userId: row['user_id'] as String,
        rating: _ratingFromValue(row['rating'] as int),
        reviewedAtMs: row['reviewed_at_ms'] as int,
        durationMs: (row['duration_ms'] as int?) ?? 0,
        deviceId: row['device_id'] as String,
        isSynced: true,
      );

  static Map<String, dynamic> _xpToRow(XpLedgerEntry e) => {
        'id': e.id,
        'user_id': e.userId,
        'source_type': e.sourceType,
        'source_id': e.sourceId,
        'xp_amount': e.xpAmount,
        'earned_at_ms': e.earnedAtMs,
        'device_id': e.deviceId,
      };

  static XpLedgerEntry _xpFromRow(Map<String, dynamic> row) => XpLedgerEntry(
        id: row['id'] as String,
        userId: row['user_id'] as String,
        sourceType: row['source_type'] as String,
        sourceId: row['source_id'] as String,
        xpAmount: row['xp_amount'] as int,
        earnedAtMs: row['earned_at_ms'] as int,
        deviceId: row['device_id'] as String,
        isSynced: true,
      );

  static Map<String, dynamic> _questToRow(UserQuestProgress q) => {
        'id': q.id,
        'user_id': q.userId,
        'quest_id': q.questId,
        'title': q.title,
        'badge': q.badge,
        'progress': q.progress,
        'target': q.target,
        'xp_reward': q.xpReward,
        'status': q.status,
        'expires_at_ms': q.expiresAtMs,
        'updated_at_ms': q.updatedAtMs,
        'device_id': q.deviceId,
      };

  static UserQuestProgress _questFromRow(Map<String, dynamic> row) =>
      UserQuestProgress(
        id: row['id'] as String,
        userId: row['user_id'] as String,
        questId: row['quest_id'] as String,
        title: row['title'] as String,
        badge: (row['badge'] as String?) ?? 'Active',
        progress: (row['progress'] as int?) ?? 0,
        target: row['target'] as int,
        xpReward: (row['xp_reward'] as int?) ?? 100,
        status: (row['status'] as String?) ?? 'active',
        expiresAtMs: (row['expires_at_ms'] as int?) ?? 0,
        updatedAtMs: (row['updated_at_ms'] as int?) ?? 0,
        deviceId: row['device_id'] as String,
        isSynced: true,
      );

  static FsrsCardPhase _phaseFromSlug(String slug) {
    return FsrsCardPhase.values.firstWhere(
      (p) => p.slug == slug,
      orElse: () => FsrsCardPhase.isNew,
    );
  }

  static FsrsRating _ratingFromValue(int value) {
    return FsrsRating.values.firstWhere(
      (r) => r.value == value,
      orElse: () => FsrsRating.good,
    );
  }
}
