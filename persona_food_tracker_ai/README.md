# Persona Food Tracker AI

A premium Flutter mobile application for food tracking with AI-powered food recognition, BMI calculator, and comprehensive analytics.

## Features

### Core Features
- **Calorie Tracking**: Daily total calculation with macronutrient breakdown
- **BMI Calculator**: Weight/height-based classification (Underweight, Normal, Overweight, Obese)
- **AI Food Recognition**: TensorFlow Lite integration for offline food detection
- **Food Recommendations**: Personalized suggestions based on BMI category
- **Calendar Tracking**: Visual daily calorie intake history
- **Analytics**: Weekly bar charts and monthly trend line charts

### AI Module
- TensorFlow Lite model integration (.tflite)
- Image picker for camera/gallery input
- Image preprocessing to 224x224
- Food label prediction mapped to calorie dataset

### Dataset
- Indian food database with 90+ entries
- Fields: food_name, calories, protein, carbs, fat, category
- Expandable CSV format for 10,000+ entries

### UI/UX
- Modern dark theme with gradient backgrounds
- Glassmorphism cards throughout the app
- Smooth animations and transitions
- Responsive design for all screen sizes
- Premium look similar to MyFitnessPal

### Screens
1. **Home Dashboard**: Overview of daily progress, quick stats, and actions
2. **BMI Screen**: Calculate and track body mass index
3. **AI Scanner**: Camera-based food recognition
4. **Calendar**: Monthly view with daily summaries
5. **Analytics**: Charts and statistics

## Project Structure

```
persona_food_tracker_ai/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── models/                   # Data models
│   │   ├── food_item.dart
│   │   ├── daily_log.dart
│   │   └── user_profile.dart
│   ├── screens/                  # UI screens
│   │   ├── home_dashboard.dart
│   │   ├── bmi_screen.dart
│   │   ├── ai_scanner_screen.dart
│   │   ├── calendar_screen.dart
│   │   └── analytics_screen.dart
│   ├── services/                 # Business logic
│   │   ├── ai_model_service.dart
│   │   ├── storage_service.dart
│   │   └── app_provider.dart
│   ├── widgets/                  # Reusable components
│   │   └── custom_widgets.dart
│   ├── utils/                    # Utilities
│   │   └── app_theme.dart
│   └── data/                     # Local data
├── assets/
│   ├── models/                   # TFLite models
│   ├── datasets/                 # Food database CSV
│   └── images/                   # App images
└── pubspec.yaml                  # Dependencies
```

## Dependencies

- **flutter**: SDK
- **google_fonts**: Typography
- **fl_chart**: Data visualization
- **provider**: State management
- **hive/hive_flutter**: Offline storage
- **image_picker**: Camera/gallery access
- **tflite_flutter**: AI inference (optional)
- **path_provider**: File system access

## Getting Started

### Prerequisites
- Flutter SDK 3.0+
- Android Studio / VS Code
- Android device or emulator

### Installation

1. Clone the repository:
```bash
cd persona_food_tracker_ai
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Adding TFLite Model (Optional)

For actual AI food recognition:

1. Train or download a food classification model
2. Convert to TFLite format
3. Place in `assets/models/food_model.tflite`
4. Update `ai_model_service.dart` to use `TFLiteFoodRecognizer`

## Usage

1. **First Launch**: 
   - Go to BMI screen
   - Enter weight, height, age, gender
   - App calculates daily calorie goal

2. **Track Food**:
   - Use AI Scanner to photograph food
   - Or manually add entries from dashboard
   - View real-time progress

3. **Monitor Progress**:
   - Check calendar for historical data
   - View analytics for trends
   - Adjust goals as needed

## Customization

### Theme Colors
Edit `lib/utils/app_theme.dart`:
```dart
primaryColor: Color(0xFF6C63FF),
secondaryColor: Color(0xFF00D9FF),
```

### Food Database
Add entries to `assets/datasets/indian_foods.csv`:
```csv
FoodName,Calories,Protein,Carbs,Fat,Category
```

## Performance Optimizations

- Lazy loading for calendar data
- Efficient chart rendering
- Minimal state rebuilds with Provider
- Offline-first architecture with Hive

## Future Enhancements

- Real-time camera scanning
- Barcode scanning for packaged foods
- Meal planning suggestions
- Social features and challenges
- Integration with fitness trackers
- Multi-language support

## License

MIT License - Feel free to use and modify for your projects.

## Support

For issues or questions, please create an issue in the repository.

---

Built with ❤️ using Flutter
