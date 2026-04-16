import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_provider.dart';
import '../widgets/custom_widgets.dart';

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _ageController = TextEditingController();
  String _gender = 'Male';
  double? _bmi;
  String? _category;

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _calculateBMI() {
    final weight = double.tryParse(_weightController.text);
    final height = double.tryParse(_heightController.text);
    final age = int.tryParse(_ageController.text);

    if (weight == null || height == null || age == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields correctly'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final provider = context.read<AppProvider>();
    setState(() {
      _bmi = provider.calculateBMI(weight, height);
      _category = provider.getBMICategory(_bmi!);
    });

    // Calculate daily calorie goal using Mifflin-St Jeor Equation
    double bmr;
    if (_gender == 'Male') {
      bmr = 10 * weight + 6.25 * height - 5 * age + 5;
    } else {
      bmr = 10 * weight + 6.25 * height - 5 * age - 161;
    }

    final activityMultiplier = 1.2; // Sedentary
    final calorieGoal = (bmr * activityMultiplier).round().toDouble();

    provider.updateUserProfile(
      weight: weight,
      height: height,
      age: age,
      gender: _gender,
      dailyCalorieGoal: calorieGoal,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Profile updated! Daily goal: ${calorieGoal.toInt()} kcal'),
        backgroundColor: const Color(0xFF00FF88),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0D1117), Color(0xFF161B22)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'BMI Calculator',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Calculate your Body Mass Index',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 32),

              // BMI Result Card
              if (_bmi != null) ...[
                GlassmorphicCard(
                  gradient: _getBMIGradient(_category!),
                  child: Column(
                    children: [
                      const Text(
                        'Your BMI',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _bmi!.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _category!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildBMIScale(),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Input Form
              GlassmorphicCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Enter Your Details',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Weight
                    TextField(
                      controller: _weightController,
                      style: const TextStyle(color: Colors.white),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Weight (kg)',
                        labelStyle: TextStyle(color: Colors.grey.shade400),
                        prefixIcon: const Icon(Icons.fitness_center, color: Color(0xFF6C63FF)),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Height
                    TextField(
                      controller: _heightController,
                      style: const TextStyle(color: Colors.white),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Height (cm)',
                        labelStyle: TextStyle(color: Colors.grey.shade400),
                        prefixIcon: const Icon(Icons.height, color: Color(0xFF6C63FF)),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Age
                    TextField(
                      controller: _ageController,
                      style: const TextStyle(color: Colors.white),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Age',
                        labelStyle: TextStyle(color: Colors.grey.shade400),
                        prefixIcon: const Icon(Icons.cake, color: Color(0xFF6C63FF)),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Gender
                    const Text(
                      'Gender',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _GenderButton(
                            text: 'Male',
                            isSelected: _gender == 'Male',
                            onTap: () => setState(() => _gender = 'Male'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _GenderButton(
                            text: 'Female',
                            isSelected: _gender == 'Female',
                            onTap: () => setState(() => _gender = 'Female'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    GradientButton(
                      text: 'Calculate BMI',
                      icon: Icons.calculate,
                      onPressed: _calculateBMI,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // BMI Categories Info
              const Text(
                'BMI Categories',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              _buildCategoryInfo('Underweight', '< 18.5', Colors.blue),
              _buildCategoryInfo('Normal', '18.5 - 24.9', Colors.green),
              _buildCategoryInfo('Overweight', '25.0 - 29.9', Colors.orange),
              _buildCategoryInfo('Obese', '≥ 30.0', Colors.red),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBMIScale() {
    return Container(
      height: 8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        gradient: const LinearGradient(
          colors: [Colors.blue, Colors.green, Colors.orange, Colors.red],
        ),
      ),
    );
  }

  Widget _buildCategoryInfo(String category, String range, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  category,
                  style: const TextStyle(color: Colors.white),
                ),
                Text(
                  range,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  LinearGradient _getBMIGradient(String category) {
    switch (category) {
      case 'Underweight':
        return const LinearGradient(colors: [Colors.blue, Colors.lightBlue]);
      case 'Normal':
        return const LinearGradient(colors: [Colors.green, Colors.lightGreen]);
      case 'Overweight':
        return const LinearGradient(colors: [Colors.orange, Colors.deepOrange]);
      case 'Obese':
        return const LinearGradient(colors: [Colors.red, Colors.deepPurple]);
      default:
        return AppTheme.primaryGradient;
    }
  }
}

class _GenderButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderButton({
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6C63FF) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF6C63FF) : Colors.grey.shade700,
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
