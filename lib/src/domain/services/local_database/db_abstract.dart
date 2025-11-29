abstract class ILocalDataBase<T> {
  /// CRUD principle
  Future<void> create({
    required String key,
    required T value,
    required String boxName,
  });
  Future<void> update({
    required String key,
    required T value,
    required String boxName,
  });
  Future<void> delete({required String key, required String boxName});
  Future<T?> read({required String key, required String boxName});
  Future<T?> getFromOtherPlace({
    required String placeName,
    required String elementKey,
    required String boxName,
  });

  /// Read all stored values in the main location/box
  Future<List<T>> readAll({required String boxName});
}
