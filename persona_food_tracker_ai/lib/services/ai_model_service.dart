import 'package:flutter/foundation.dart';

class FoodRecognitionResult {
  final String foodName;
  final double confidence;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;

  FoodRecognitionResult({
    required this.foodName,
    required this.confidence,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });
}

abstract class AIModelService {
  Future<void> initialize();
  Future<FoodRecognitionResult?> recognizeFood(dynamic image);
  bool get isInitialized;
}

class TFLiteFoodRecognizer implements AIModelService {
  // Placeholder for TFLite implementation
  // In actual implementation, this would use tflite_flutter
  
  bool _initialized = false;
  
  @override
  bool get isInitialized => _initialized;

  @override
  Future<void> initialize() async {
    // Load TFLite model from assets
    // interpreter = await Interpreter.fromAsset('assets/models/food_model.tflite');
    await Future.delayed(const Duration(milliseconds: 500));
    _initialized = true;
    debugPrint('TFLite model initialized');
  }

  @override
  Future<FoodRecognitionResult?> recognizeFood(dynamic image) async {
    if (!_initialized) {
      throw Exception('Model not initialized');
    }

    // Simulate AI recognition (replace with actual TFLite inference)
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Mock result - in production, this would come from TFLite model
    return FoodRecognitionResult(
      foodName: 'Biryani',
      confidence: 0.92,
      calories: 450,
      protein: 18.5,
      carbs: 52.0,
      fat: 18.0,
    );
  }
}

// Fallback recognizer for demo purposes
class DemoFoodRecognizer implements AIModelService {
  bool _initialized = false;
  
  final List<Map<String, dynamic>> _foodDatabase = [
    {'name': 'Biryani', 'calories': 450, 'protein': 18.5, 'carbs': 52.0, 'fat': 18.0},
    {'name': 'Dosa', 'calories': 168, 'protein': 4.2, 'carbs': 30.0, 'fat': 3.5},
    {'name': 'Idli', 'calories': 58, 'protein': 2.0, 'carbs': 11.0, 'fat': 0.5},
    {'name': 'Butter Chicken', 'calories': 438, 'protein': 28.0, 'carbs': 9.0, 'fat': 32.0},
    {'name': 'Paneer Tikka', 'calories': 270, 'protein': 14.0, 'carbs': 6.0, 'fat': 20.0},
    {'name': 'Chole Bhature', 'calories': 427, 'protein': 12.0, 'carbs': 58.0, 'fat': 16.0},
    {'name': 'Masala Dosa', 'calories': 230, 'protein': 5.0, 'carbs': 38.0, 'fat': 6.0},
    {'name': 'Palak Paneer', 'calories': 265, 'protein': 12.0, 'carbs': 8.0, 'fat': 20.0},
    {'name': 'Tandoori Chicken', 'calories': 275, 'protein': 35.0, 'carbs': 3.0, 'fat': 12.0},
    {'name': 'Aloo Gobi', 'calories': 155, 'protein': 4.0, 'carbs': 22.0, 'fat': 6.0},
    {'name': 'Rajma Chawal', 'calories': 350, 'protein': 14.0, 'carbs': 58.0, 'fat': 7.0},
    {'name': 'Samosa', 'calories': 262, 'protein': 5.0, 'carbs': 28.0, 'fat': 15.0},
    {'name': 'Pav Bhaji', 'calories': 285, 'protein': 7.0, 'carbs': 42.0, 'fat': 10.0},
    {'name': 'Kebabs', 'calories': 310, 'protein': 22.0, 'carbs': 5.0, 'fat': 22.0},
    {'name': 'Lassi', 'calories': 185, 'protein': 6.0, 'carbs': 28.0, 'fat': 5.0},
  ];

  @override
  bool get isInitialized => _initialized;

  @override
  Future<void> initialize() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _initialized = true;
    debugPrint('Demo recognizer initialized with ${_foodDatabase.length} foods');
  }

  @override
  Future<FoodRecognitionResult?> recognizeFood(dynamic image) async {
    if (!_initialized) {
      throw Exception('Recognizer not initialized');
    }

    await Future.delayed(const Duration(milliseconds: 600));
    
    // Random selection for demo
    final random = DateTime.now().millisecond;
    final food = _foodDatabase[random % _foodDatabase.length];
    
    return FoodRecognitionResult(
      foodName: food['name'] as String,
      confidence: 0.85 + (random % 15) / 100,
      calories: food['calories'] as double,
      protein: food['protein'] as double,
      carbs: food['carbs'] as double,
      fat: food['fat'] as double,
    );
  }
}
