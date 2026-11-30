/// Storage-agnostic CRUD. No Flutter, no SQLite, no HTTP.
///
/// Implementations live in `data/`. Bind them in `di/composition_root.dart`.
abstract interface class EntityStore<T> {
  Future<void> ensureOpen();

  Future<void> save(T item);

  Future<void> delete(String id);

  Future<T?> getById(String id);

  Future<List<T>> getAll();
}
