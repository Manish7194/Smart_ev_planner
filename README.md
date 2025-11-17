# Smart EV Planner App

A Flutter application designed for HUM Mobility to help EV drivers plan their trips efficiently by calculating distance, battery consumption, and costs.

## 📱 Features

### 1. Trip Planner (Home Screen)
- Input start location and destination
- Select vehicle type (2W/3W/Loader) and model
- Set operational range and current battery charge
- Calculate comprehensive trip metrics including:
  - Total distance
  - Available range at start and end
  - Ending battery percentage
  - Number of recharges needed
  - Top-up costs and trip costs
  - Savings compared to petrol vehicles
  - Route optimization insights
  - Strategic suggestions for better trip planning

### 2. Saved Plans
- Save trip plans for future reference
- View all saved plans with key metrics
- Detailed view of any saved plan
- Delete individual or all saved plans

### 3. Tips & Charging Stations
- **EV Driving Tips**: 10 comprehensive tips for optimal EV usage
- **Charging Stations**: List of 10 charging stations across NCR
  - Filter by city
  - View station type (Fast/Slow)
  - See available connector types
  - Check operational status

## 🏗️ Technical Architecture

### State Management
**Riverpod** - Chosen for its:
- Type-safe state management
- Better testability
- No BuildContext dependency
- Excellent developer experience
- Modern and recommended by Flutter team

### Local Storage
**Hive** - Chosen for:
- Fast NoSQL database
- Type-safe with code generation
- Better performance than SharedPreferences
- Supports complex objects
- Perfect for storing trip plans

### Navigation
**Named Routes** - Simple and effective for this app size with 3 main screens

### Folder Structure
```
lib/
├── models/              # Data models
│   ├── trip_plan.dart
│   ├── vehicle_model.dart
│   └── charging_station.dart
├── providers/           # Riverpod state management
│   └── trip_provider.dart
├── screens/            # UI screens
│   ├── home_screen.dart
│   ├── saved_plans_screen.dart
│   ├── tips_screen.dart
│   └── main_navigation.dart
├── services/           # Business logic & storage
│   ├── trip_calculator.dart
│   └── storage_service.dart
├── widgets/            # Reusable widgets
│   └── trip_summary_card.dart
└── main.dart           # App entry point
```

## 🧮 Calculation Logic

### Key Formulas Implemented:

1. **Available Range at Start** = (Operational Range × Current Battery %) ÷ 100
2. **Available Range at End** = Available Range at Start - Total Distance
3. **Ending Battery %** = (Available Range at End ÷ Operational Range) × 100
4. **Recharges Needed** = ⌈Total Distance ÷ Available Range at Start⌉ - 1
5. **Top-Up Cost** = Recharges Needed × ₹40
6. **Trip Cost** = Distance × ₹5/km
7. **Savings vs Petrol** = Distance × (₹10 - ₹5) = Distance × ₹5/km

### Mock Distance Calculation
Since we don't have API integration, distance is calculated using a hash-based mock function that generates consistent distances between 10-200 km based on location names.

### Strategic Suggestions
The app intelligently suggests:
- Whether the trip is possible without recharge
- Warnings for low battery at destination
- Recommendations to add more charge
- Optimal charging stop points

## 🚀 Setup & Installation

### Prerequisites
- Flutter SDK (3.x or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Steps to Run

1. **Clone or extract the project**
   ```bash
   cd smart_ev_planner
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**
   ```bash
   flutter packages pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

5. **Build APK**
   ```bash
   flutter build apk --release
   ```
   APK will be available at: `build/app/outputs/flutter-apk/app-release.apk`

## 📦 Dependencies

- **flutter_riverpod**: State management
- **hive & hive_flutter**: Local storage
- **intl**: Date formatting
- **hive_generator & build_runner**: Code generation

## 🎨 Design Decisions

### UI/UX
- Clean, modern interface with card-based design
- Color-coded metrics for easy understanding
- Gradient headers for visual appeal
- Bottom navigation for easy access to all features
- Proper spacing and visual hierarchy

### Color Scheme
- Primary: Green (eco-friendly, EV theme)
- Secondary colors for different metrics (Orange for distance, Blue for battery, etc.)
- Consistent with HUM Mobility's green branding

### Responsive Design
- Works on all screen sizes
- Proper scrolling for content overflow
- Flexible layouts with proper constraints

## 🧪 Assumptions Made

1. **Distance Calculation**: Mock calculation based on location hash (in production, would use Google Distance Matrix API)

2. **Vehicle Data**: Pre-populated with realistic Indian EV models and their operational ranges

3. **Charging Stations**: Static data for NCR region (in production, would fetch from an API)

4. **Cost Calculations**:
   - EV cost: ₹5/km
   - Petrol cost: ₹10/km
   - Recharge cost: ₹40 per session

5. **Battery Efficiency**: Linear battery consumption (actual EVs have variable efficiency based on speed, terrain, weather)

## 🛠️ Challenges Faced & Solutions

### Challenge 1: State Management Choice
**Problem**: Deciding between Provider, Riverpod, Bloc, and GetX
**Solution**: Chose Riverpod for its modern approach, type safety, and better developer experience

### Challenge 2: Complex Calculations
**Problem**: Managing multiple interdependent calculations
**Solution**: Created dedicated `TripCalculator` service with pure functions for each metric

### Challenge 3: Data Persistence
**Problem**: Storing complex trip objects locally
**Solution**: Used Hive with code generation for type-safe storage of trip plans

### Challenge 4: UI/UX for Dense Information
**Problem**: Displaying 11+ metrics without overwhelming the user
**Solution**: 
- Used color-coded card grid layout
- Grouped related metrics together
- Added visual icons for quick recognition
- Implemented expandable detail views

## 💡 Future Enhancements

1. **Google Maps Integration**: Real distance calculation and route visualization
2. **Real-time Battery Monitoring**: Integration with vehicle OBD
3. **Weather API**: Factor in weather conditions for accurate range prediction
4. **Charging Station Availability**: Real-time slot booking
5. **Social Features**: Share trips with other drivers
6. **Analytics Dashboard**: Track fuel savings over time
7. **Push Notifications**: Remind to charge before long trips

## 👤 Developer

**Your Name**
- Email: manishmourya7194@gmail.com
- GitHub: github.com/manish7194

## 📄 License

This project was developed as part of the HUM Mobility Flutter Developer Assignment.

---

**Built with ❤️ using Flutter for HUM Mobility**