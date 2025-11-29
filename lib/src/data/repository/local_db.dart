import 'package:hive_flutter/hive_flutter.dart';
import 'package:password_manager/src/domain/services/local_database/db_abstract.dart';

class HiveLocalDatabase<T> implements ILocalDataBase<T> {
  Future<Box<dynamic>> _openBox({required String name}) => Hive.openBox(name);

  @override
  Future<void> create({
    required String key,
    required value,
    required String boxName,
  }) async {
    var box = await _openBox(name: boxName);
    await box.add(value);
  }

  @override
  Future<void> delete({required String key, required String boxName}) async {
    // D operation: try to delete via index, then via key
    var box = await _openBox(name: boxName);
    try {
      await box.deleteAt(int.parse(key));
    } catch (e) {
      await box.delete(key);
    }
  }

  @override
  Future<T?> read({required String key, required String boxName}) async {
    var box = await _openBox(name: boxName);;
    T? value;
    try {
      value = box.getAt(int.parse(key));
    } catch (e) {
      value = box.get(key);
    }
    return value;
  }

  @override
  Future<void> update({
    required String key,
    required value,
    required String boxName,
  }) async {
    var box = await _openBox(name: boxName);;
    await box.put(key, value);
  }

  @override
  Future<T?> getFromOtherPlace({
    required String placeName,
    required String elementKey,
    required String boxName,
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
  Future<List<T>> readAll({required String boxName}) async {
    final box = await _openBox(name: boxName);;
    return box.values.cast<T>().toList();
  }
}
