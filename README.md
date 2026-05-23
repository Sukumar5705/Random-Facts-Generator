# Random Facts Generator 🤓

A beautifully designed Flutter application that fetches and displays random useless facts from a public API with smooth animations, live clock updates, multi-language support, and dynamic UI color transitions. Built using modern Flutter practices and Material 3 design principles. 

---

## 📱 Preview

### Features Included

* 🎲 Random useless facts generator
* 🌍 Multi-language support (English & German)
* 📄 JSON / Plain Text response formats
* 🎨 Dynamic animated background colors
* ⏰ Live real-time clock display
* ✨ Smooth fade animations
* 📱 Responsive Material 3 UI
* 🔤 Custom typography using Google Fonts
* ⚡ Fast API integration using HTTP package

---

# 🚀 Tech Stack

| Technology   | Purpose                     |
| ------------ | --------------------------- |
| Flutter      | Cross-platform UI framework |
| Dart         | Programming language        |
| Material 3   | Modern UI design            |
| HTTP Package | API requests                |
| Google Fonts | Custom typography           |
| Intl Package | Date & time formatting      |

---

# 📂 Project Structure

```bash
lib/
│
├── main.dart        # Main application entry point
```

---

# 🛠️ Dependencies

Add the following dependencies in your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.2.0
  google_fonts: ^6.2.1
  intl: ^0.19.0
```

---

# 📦 Installation

## 1️⃣ Clone the Repository

```bash
git clone https://github.com/your-username/random-facts-generator.git
```

## 2️⃣ Navigate into the Project

```bash
cd random-facts-generator
```

## 3️⃣ Install Dependencies

```bash
flutter pub get
```

## 4️⃣ Run the Application

```bash
flutter run
```

---

# 🌐 API Used

This project uses the public Useless Facts API:

```bash
https://uselessfacts.jsph.pl/api/v2/facts/random
```

### Example Request

```bash
GET /api/v2/facts/random?language=en
```

---

# 🎯 Core Functionalities

## 🔹 Fetch Random Facts

The app makes asynchronous API requests using the `http` package and displays the returned fact dynamically.

## 🔹 Live Clock Stream

A periodic stream updates the real-time clock every second using the `intl` package.

## 🔹 Dynamic Theme Experience

Every fetched fact changes the application's background color randomly for a visually engaging experience.

## 🔹 Animated Fact Transitions

Facts appear using smooth fade animations powered by `AnimatedSwitcher`.

---

# 🧠 Key Flutter Concepts Used

* Stateful Widgets
* Async/Await
* HTTP Networking
* JSON Parsing
* StreamBuilder
* AnimatedContainer
* AnimatedSwitcher
* Material 3 Theming
* Custom Fonts
* Responsive UI Design

---

# 📸 UI Components

| Component         | Description                   |
| ----------------- | ----------------------------- |
| AppBar            | Displays app title            |
| StreamBuilder     | Live clock updates            |
| AnimatedContainer | Smooth background transitions |
| AnimatedSwitcher  | Fact fade animations          |
| DropdownButton    | Language & format selection   |
| ElevatedButton    | Fetch random fact             |

---

# 🔄 State Management

This project uses Flutter’s built-in `setState()` for lightweight local state management.

Managed states include:

* Current fact
* Loading state
* Selected language
* Response format
* Dynamic background color

---

# ⚡ Performance Optimizations

* Lightweight architecture
* Minimal widget rebuilds
* Efficient asynchronous API handling
* Animated transitions optimized for smooth UI rendering

---

# 🧪 Future Improvements

* ❤️ Favorite facts feature
* 📜 Fact history
* 🌙 Dark mode support
* 🌐 More language options
* 🔊 Text-to-speech integration
* 📤 Share fact functionality
* 💾 Offline caching
* 🎭 Better animations

---

# 📱 Platform Support

| Platform | Supported |
| -------- | --------- |
| Android  | ✅         |
| iOS      | ✅         |
| Web      | ✅         |
| Windows  | ✅         |
| macOS    | ✅         |
| Linux    | ✅         |

---

# 🔒 Error Handling

The application gracefully handles:

* Network failures
* API errors
* Invalid responses
* Loading states

---

# 📖 Learning Outcomes

This project is ideal for learning:

* Flutter fundamentals
* REST API integration
* State management basics
* UI animations
* Async programming in Dart
* Material Design implementation

---

# 🤝 Contributing

Contributions are welcome!

## Steps to Contribute

1. Fork the repository
2. Create a new branch

```bash
git checkout -b feature-name
```

3. Commit your changes

```bash
git commit -m "Added new feature"
```

4. Push to GitHub

```bash
git push origin feature-name
```

5. Open a Pull Request

---

# 📝 License

This project is licensed under the MIT License.

```text
MIT License © 2026
```

---

# 👨‍💻 Author

Developed with Flutter ❤️

**Your Name Here**

* GitHub: `https://github.com/your-username`
* LinkedIn: `https://linkedin.com/in/your-profile`

---

# ⭐ Show Your Support

If you like this project:

* ⭐ Star the repository
* 🍴 Fork the project
* 🛠️ Contribute improvements
* 📢 Share with others

---

# 📌 Screenshots (Optional)

Add screenshots here for better project presentation.

```markdown
![Home Screen](assets/screenshots/home.png)
```

---

# 🚀 Deployment

## Build APK

```bash
flutter build apk
```

## Build Web

```bash
flutter build web
```

## Build Windows App

```bash
flutter build windows
```

---

# 💡 Inspiration

Built to demonstrate modern Flutter UI development with API integration and smooth user experience design principles.
