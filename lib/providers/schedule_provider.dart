import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/schedule_item.dart';
import '../services/notification_service.dart';

class ScheduleProvider extends ChangeNotifier {
  static const _storageKey = 'schedule_so_items_v1';
  List<ScheduleItem> _items = [];

  List<ScheduleItem> get items {
    final sorted = List<ScheduleItem>.from(_items);
    sorted.sort((a, b) => a.time.compareTo(b.time));
    return sorted;
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null) {
      final decoded = jsonDecode(raw) as List<dynamic>;
      _items = decoded
          .map((e) => ScheduleItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      // 첫 실행 기본 예시
      _items = [
        ScheduleItem(id: '1', title: '아침 일정 확인', time: '08:00'),
        ScheduleItem(id: '2', title: '오전 집중 업무', time: '10:00'),
        ScheduleItem(id: '3', title: '하루 마무리 정리', time: '21:00'),
      ];
      await _save();
    }
    notifyListeners();
  }

  Future<void> addItem(String title, String time, bool notify) async {
    final item = ScheduleItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      time: time,
      notify: notify,
    );
    _items.add(item);
    await _save();

    if (notify) {
      final parts = time.split(':');
      await NotificationService.instance.scheduleDaily(
        id: item.id.hashCode & 0x7fffffff,
        title: title,
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );
    }
    notifyListeners();
  }

  Future<void> toggleDone(String id) async {
    final index = _items.indexWhere((e) => e.id == id);
    if (index == -1) return;
    _items[index] = _items[index].copyWith(isDone: !_items[index].isDone);
    await _save();
    notifyListeners();
  }

  Future<void> deleteItem(String id) async {
    _items.removeWhere((e) => e.id == id);
    await NotificationService.instance.cancel(id.hashCode & 0x7fffffff);
    await _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_items.map((e) => e.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }
}
