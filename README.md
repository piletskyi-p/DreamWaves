# 🌙 DreamWaves

**DreamWaves** is an elegant iOS app designed to help you wake up during your lightest sleep phase, making mornings easier and more refreshing. Built with SwiftUI, it calculates optimal bedtime and wake-up times based on natural sleep cycles.

## ✨ Features

- **Smart Sleep Calculation**: Calculates optimal sleep and wake times based on 90-minute sleep cycles
- **Dual Mode Operation**: 
  - Set bedtime → Get optimal wake-up times
  - Set wake-up time → Get optimal bedtimes
- **Sleep Now Feature**: Instantly calculate wake-up times if you're going to bed right now
- **Visual Mood Indicators**: Emoji indicators showing how you'll likely feel at each wake-up time:
  - 😊 Refreshed (5-6 cycles)
  - 😐 Okay (3-4 cycles) 
  - 😴 Groggy (1-2 cycles)
- **Beautiful UI**: Gradient background with smooth animations and custom button styles
- **Educational Information**: Explains the science behind sleep cycles

## 🧠 How It Works

DreamWaves uses sleep science principles:
- **15 minutes**: Average time to fall asleep
- **90 minutes**: Duration of one complete sleep cycle (light sleep → deep sleep → REM → light sleep)
- **Multiple cycles**: Calculates 6 different wake-up/bedtime options for flexibility

The app helps you wake up during light sleep phases, which naturally makes you feel more alert and refreshed.

## 🛠 Technical Details

### Built With
- **SwiftUI**: Modern declarative UI framework
- **Swift**: iOS native development
- **Xcode**: Development environment

### Architecture
- Single-view app with state management using `@State`
- Custom button styles (`GrowingButton`, `NavigationButton`)
- Date picker integration for time selection
- Smooth view transitions with animations

### Key Components
- `ContentView`: Main interface with time pickers and results
- `EmotionType`: Enum for mood indicators
- Custom animations and styling
- Sleep cycle calculation algorithm

### Project Structure
```
DreamWaves/
├── DreamWaves/
│   ├── DreamWavesApp.swift      # App entry point
│   ├── ContentView.swift        # Main UI and logic
│   └── Assets.xcassets/         # App icons and assets
├── DreamWavesTests/             # Unit tests
├── DreamWavesUITests/           # UI tests
└── DreamWaves.xcodeproj/        # Xcode project file
```

## 🎨 Design

The app features:
- **Color Scheme**: Purple gradient (deep blue to violet)
- **Typography**: Arial Rounded MT Bold for a friendly, modern look
- **Interactive Elements**: Scaling button animations for tactile feedback
- **Layout**: Centered design optimized for various iPhone screen sizes

## 🔬 Sleep Science Behind DreamWaves

Sleep occurs in cycles, each lasting approximately 90 minutes:
1. **Light Sleep** (N1): Transition from wakefulness
2. **Deep Sleep** (N2-N3): Physical restoration and memory consolidation  
3. **REM Sleep**: Mental restoration and dreaming
4. **Back to Light Sleep**: Natural wake-up window

Waking during light sleep phases (end of cycles) helps you feel more alert and avoid sleep inertia.

### Development Guidelines
- Follow Swift style conventions
- Add tests for new features
- Update documentation as needed
- Ensure UI remains accessible

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Sleep research and cycle science
- SwiftUI documentation and community
- iOS design guidelines and best practices

---

**Sleep better, wake up refreshed! 🌙✨**