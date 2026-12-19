/// Sync state of an entity — designed in from day 1 so the future
/// remote/sync layer (Phase 7) needs no schema change.
enum SyncStatus { clean, dirty, conflict }
