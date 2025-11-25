import 'package:hive_flutter/hive_flutter.dart';
import 'package:password_manager/src/domain/services/local_database/db_abstract.dart';

class HiveLocalDatabase<T> implements ILocalDataBase<T> {
  @override
  final String locationName;

  HiveLocalDatabase({required this.locationName});
  Future<Box> get _box async => await Hive.openBox(locationName);

  @override
  Future<void> create({required String key, required value}) async {
    // For hive C operation name isn't really needed
    var box = await _box;
    await box.add(value);
  }

  @override
  Future<void> delete({required String key}) async {
    // D operation: try to delete via index, then via key
    var box = await _box;
    try {
      await box.deleteAt(int.parse(key));
    } catch (e) {
      await box.delete(key);
    }
  }

  @override
  Future<T?> read({required String key}) async {
    var box = await _box;
    T? value;
    try {
      value = box.getAt(int.parse(key));
    } catch (e) {
      value = box.get(key);
    }
    return value;
  }

  @override
  Future<void> update({required String key, required value}) async {
    var box = await _box;
    await box.put(key, value);
  }

  @override
  Future<T?> getFromOtherPlace({
    required String placeName,
    required String elementKey,
  }) async {
    var box = await Hive.openBox(placeName);
    T? value;

    try {
      value = box.getAt(int.parse(elementKey));
    } catch (e) {
      value = box.get(elementKey);
    }
    return value;
  }

  @override
  Future<List<T>> readAll() async {
    final box = await _box;
    return box.values.cast<T>().toList();
  }
}
