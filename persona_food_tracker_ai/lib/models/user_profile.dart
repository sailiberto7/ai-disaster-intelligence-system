class UserProfile {
  final String id;
  final double weight; // in kg
  final double height; // in cm
  final int age;
  final String gender;
  final double activityLevel;
  final double dailyCalorieGoal;

  UserProfile({
    required this.id,
    required this.weight,
    required this.height,
    required this.age,
    required this.gender,
    this.activityLevel = 1.2,
    required this.dailyCalorieGoal,
  });

  double get bmi {
    final heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  String get bmiCategory {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 24.9) return 'Normal';
    if (bmi < 29.9) return 'Overweight';
    return 'Obese';
  }

  UserProfile copyWith({
    String? id,
    double? weight,
    double? height,
    int? age,
    String? gender,
    double? activityLevel,
    double? dailyCalorieGoal,
  }) {
    return UserProfile(
      id: id ?? this.id,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      activityLevel: activityLevel ?? this.activityLevel,
      dailyCalorieGoal: dailyCalorieGoal ?? this.dailyCalorieGoal,
    );
  }
}
