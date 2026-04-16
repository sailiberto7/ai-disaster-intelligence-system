import 'package:hive_flutter/hive_flutter.dart';
import '../models/daily_log.dart';
import '../models/food_item.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  late Box<DailyLog> _dailyLogBox;
  late Box<FoodItem> _foodBox;
  late Box<dynamic> _settingsBox;

  Future<void> initialize() async {
    await Hive.initFlutter();
    
    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(FoodItemAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(DailyLogAdapter());
    }

    // Open boxes
    _dailyLogBox = await Hive.openBox<DailyLog>('daily_logs');
    _foodBox = await Hive.openBox<FoodItem>('food_items');
    _settingsBox = await Hive.openBox('settings');
  }

  // Daily Log Operations
  Future<void> saveDailyLog(DailyLog log) async {
    await _dailyLogBox.put(log.date, log);
  }

  DailyLog? getDailyLog(String date) {
    return _dailyLogBox.get(date);
  }

  Future<DailyLog> getOrCreateDailyLog(String date) async {
    var log = getDailyLog(date);
    if (log == null) {
      log = DailyLog(date: date);
      await saveDailyLog(log);
    }
    return log;
  }

  Future<void> addFoodEntry(String date, FoodItem food) async {
    final log = await getOrCreateDailyLog(date);
    final updatedEntries = List<String>.from(log.foodEntries)..add(food.foodName);
    
    final updatedLog = DailyLog(
      date: log.date,
      totalCalories: log.totalCalories + food.calories,
      totalProtein: log.totalProtein + food.protein,
      totalCarbs: log.totalCarbs + food.carbs,
      totalFat: log.totalFat + food.fat,
      foodEntries: updatedEntries,
      weight: log.weight,
      height: log.height,
      bmi: log.bmi,
    );
    
    await saveDailyLog(updatedLog);
  }

  List<DailyLog> getLast7DaysLogs() {
    final logs = <DailyLog>[];
    for (int i = 0; i < 7; i++) {
      final date = DateTime.now().subtract(Duration(days: i));
      final dateStr = _formatDate(date);
      final log = getDailyLog(dateStr);
      if (log != null) {
        logs.add(log);
      } else {
        logs.add(DailyLog(date: dateStr));
      }
    }
    return logs.reversed.toList();
  }

  List<DailyLog> getLast30DaysLogs() {
    final logs = <DailyLog>[];
    for (int i = 0; i < 30; i++) {
      final date = DateTime.now().subtract(Duration(days: i));
      final dateStr = _formatDate(date);
      final log = getDailyLog(dateStr);
      if (log != null) {
        logs.add(log);
      } else {
        logs.add(DailyLog(date: dateStr));
      }
    }
    return logs.reversed.toList();
  }

  // Settings Operations
  Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  T? getSetting<T>(String key, {T? defaultValue}) {
    return _settingsBox.get(key, defaultValue: defaultValue) as T?;
  }

  // User Profile Operations
  Future<void> saveUserProfile({
    required double weight,
    required double height,
    required int age,
    required String gender,
    required double dailyCalorieGoal,
  }) async {
    await _settingsBox.put('weight', weight);
    await _settingsBox.put('height', height);
    await _settingsBox.put('age', age);
    await _settingsBox.put('gender', gender);
    await _settingsBox.put('dailyCalorieGoal', dailyCalorieGoal);
  }

  Map<String, dynamic>? getUserProfile() {
    if (!_settingsBox.containsKey('weight')) return null;
    
    return {
      'weight': _settingsBox.get('weight'),
      'height': _settingsBox.get('height'),
      'age': _settingsBox.get('age'),
      'gender': _settingsBox.get('gender'),
      'dailyCalorieGoal': _settingsBox.get('dailyCalorieGoal'),
    };
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  Future<void> clearAllData() async {
    await _dailyLogBox.clear();
    await _foodBox.clear();
    await _settingsBox.clear();
  }
}
