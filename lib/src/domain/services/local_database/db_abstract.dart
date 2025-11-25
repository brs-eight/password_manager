abstract class ILocalDataBase<T> {
  /// CRUD principle
  Future<void> create({required String key, required T value});
  Future<void> update({required String key, required T value});
  Future<void> delete({required String key});
  Future<T?> read({required String key});
  Future<T?> getFromOtherPlace({
    required String placeName,
    required String elementKey,
  });

  /// Read all stored values in the main location/box
  Future<List<T>> readAll();

  String get locationName;
}
