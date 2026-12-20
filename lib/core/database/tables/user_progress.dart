import 'package:drift/drift.dart';

/// User Progression, Daily Streaks, and Script Calibration State
class UserProgress extends Table {
  TextColumn get userId => text()(); // Primary key (e.g. 'local_user' or Supabase UUID)
  TextColumn get selectedBridgeLanguage => text()(); // 'en', 'ur', 'fa', 'ps', 'tr'
  IntColumn get dailyStreak => integer().withDefault(const Constant(0))();
  TextColumn get lastActiveDate => text()(); // 'YYYY-MM-DD'
  IntColumn get streakFreezeCount => integer().withDefault(const Constant(2))();
  IntColumn get totalXp => integer().withDefault(const Constant(0))();
  IntColumn get scriptProficiencyLevel => integer().withDefault(const Constant(0))(); // 0=Latin/Beginner, 1=Perso-Arabic, 2=Quranic Naskh

  @override
  Set<Column> get primaryKey => {userId};
}
