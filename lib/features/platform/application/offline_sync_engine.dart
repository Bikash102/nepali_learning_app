import '../domain/sync_operation.dart';

class OfflineSyncEngine {
  final List<SyncOperation> _pendingOperations = <SyncOperation>[];

  void enqueue(SyncOperation operation) {
    _pendingOperations.add(operation);
  }

  List<SyncOperation> get pendingOperations => List<SyncOperation>.unmodifiable(_pendingOperations);

  List<SyncOperation> flushPending() {
    final flushed = List<SyncOperation>.from(_pendingOperations);
    _pendingOperations.clear();
    return flushed;
  }
}
