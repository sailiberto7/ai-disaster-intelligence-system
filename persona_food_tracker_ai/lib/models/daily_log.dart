import 'package:hive/hive.dart';

part 'daily_log.g.dart';

@HiveType(typeId: 1)
class DailyLog extends HiveObject {
  @HiveField(0)
  String date;

  @HiveField(1)
  double totalCalories;

  @HiveField(2)
  double totalProtein;

  @HiveField(3)
  double totalCarbs;

  @HiveField(4)
  double totalFat;

  @HiveField(5)
  List<String> foodEntries;

  @HiveField(6)
  double? weight;

  @HiveField(7)
  double? height;

  @HiveField(8)
  double? bmi;

  DailyLog({
    required this.date,
    this.totalCalories = 0,
    this.totalProtein = 0,
    this.totalCarbs = 0,
    this.totalFat = 0,
    this.foodEntries = const [],
    this.weight,
    this.height,
    this.bmi,
  });
}
