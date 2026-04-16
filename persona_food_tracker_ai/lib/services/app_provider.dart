import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../services/storage_service.dart';

class AppProvider with ChangeNotifier {
  final StorageService _storage = StorageService();
  
  UserProfile? _userProfile;
  bool _isLoading = true;
  String _currentDate = '';
  
  double _todayCalories = 0;
  double _todayProtein = 0;
  double _todayCarbs = 0;
  double _todayFat = 0;

  UserProfile? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  String get currentDate => _currentDate;
  double get todayCalories => _todayCalories;
  double get todayProtein => _todayProtein;
  double get todayCarbs => _todayCarbs;
  double get todayFat => _todayFat;

  Future<void> initialize() async {
    await _storage.initialize();
    _loadUserProfile();
    _loadTodayData();
    _isLoading = false;
    notifyListeners();
  }

  void _loadUserProfile() {
    final profileData = _storage.getUserProfile();
    if (profileData != null) {
      _userProfile = UserProfile(
        id: 'user_1',
        weight: profileData['weight'] as double,
        height: profileData['height'] as double,
        age: profileData['age'] as int,
        gender: profileData['gender'] as String,
        dailyCalorieGoal: profileData['dailyCalorieGoal'] as double,
      );
    }
  }

  void _loadTodayData() {
    _currentDate = _formatDate(DateTime.now());
    final log = _storage.getDailyLog(_currentDate);
    if (log != null) {
      _todayCalories = log.totalCalories;
      _todayProtein = log.totalProtein;
      _todayCarbs = log.totalCarbs;
      _todayFat = log.totalFat;
    }
  }

  Future<void> updateUserProfile({
    required double weight,
    required double height,
    required int age,
    required String gender,
    required double dailyCalorieGoal,
  }) async {
    await _storage.saveUserProfile(
      weight: weight,
      height: height,
      age: age,
      gender: gender,
      dailyCalorieGoal: dailyCalorieGoal,
    );
    
    _userProfile = UserProfile(
      id: 'user_1',
      weight: weight,
      height: height,
      age: age,
      gender: gender,
      dailyCalorieGoal: dailyCalorieGoal,
    );
    
    notifyListeners();
  }

  Future<void> addFoodEntry({
    required String foodName,
    required double calories,
    required double protein,
    required double carbs,
    required double fat,
  }) async {
    final foodItem = _createFoodItem(foodName, calories, protein, carbs, fat);
    await _storage.addFoodEntry(_currentDate, foodItem);
    
    _todayCalories += calories;
    _todayProtein += protein;
    _todayCarbs += carbs;
    _todayFat += fat;
    
    notifyListeners();
  }

  dynamic _createFoodItem(String name, double cal, double prot, double carb, double fat) {
    // Simplified - in production would use actual FoodItem class with generated adapter
    return {
      'foodName': name,
      'calories': cal,
      'protein': prot,
      'carbs': carb,
      'fat': fat,
      'category': 'General',
    };
  }

  List<Map<String, dynamic>> getLast7DaysData() {
    final logs = _storage.getLast7DaysLogs();
    return logs.map((log) => {
      'date': log.date,
      'calories': log.totalCalories,
      'protein': log.totalProtein,
      'carbs': log.totalCarbs,
      'fat': log.totalFat,
    }).toList();
  }

  List<Map<String, dynamic>> getLast30DaysData() {
    final logs = _storage.getLast30DaysLogs();
    return logs.map((log) => {
      'date': log.date,
      'calories': log.totalCalories,
    }).toList();
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  double calculateBMI(double weight, double height) {
    final heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  String getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 24.9) return 'Normal';
    if (bmi < 29.9) return 'Overweight';
    return 'Obese';
  }

  Color getBMIColor(String category) {
    switch (category) {
      case 'Underweight':
        return Colors.blue;
      case 'Normal':
        return Colors.green;
      case 'Overweight':
        return Colors.orange;
      case 'Obese':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
