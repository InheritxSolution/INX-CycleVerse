# 🚲 Cycleverse Enterprise Showcase

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Inheritx](https://img.shields.io/badge/Developed%20By-Inheritx%20Solutions-blue?style=for-the-badge)](https://www.inheritx.com)

**Cycleverse** is a world-class, enterprise-grade Flutter e-commerce application developed as a technical showcase for **Inheritx Solutions**. It demonstrates the pinnacle of Flutter engineering, featuring a modular Clean Architecture, advanced animations, and robust state management designed to scale for high-end retail applications.

---

## 📸 App Screenshots

<p align="center">
  <img src="screenshots/media__1777778125669.jpg" width="180" />
  <img src="screenshots/media__1777778131430.jpg" width="180" />
  <img src="screenshots/media__1777778135505.jpg" width="180" />
  <img src="screenshots/media__1777778142242.jpg" width="180" />
  <img src="screenshots/media__1777778145518.jpg" width="180" />
</p>

---

## 🚀 Key Features

| Feature | Description | Status |
| :--- | :--- | :--- |
| **Clean Architecture** | Decoupled Presentation, Domain, and Data layers following SOLID principles. | ✅ |
| **BLoC State Management** | Predictable, event-driven state management using `flutter_bloc`. | ✅ |
| **Premium UI/UX** | Glassmorphic design, custom clippers, and micro-interactions. | ✅ |
| **Advanced Animations** | Hero transitions and custom page route builders for a "wow" factor. | ✅ |
| **Dependency Injection** | Centralized service locator using `get_it`. | ✅ |
| **Mock Repository** | Fully functional UI showcase with mock data repositories. | ✅ |
| **Unit Testing** | Rigorous BLoC testing using `bloc_test` and `mocktail`. | ✅ |
| **Declarative Routing** | Modern navigation management using `go_router`. | ✅ |

---

## 🏗️ Architecture

The project follows the **Clean Architecture** pattern to ensure maintainability, testability, and scalability.

```mermaid
graph TD
    A[Presentation Layer] --> B[Domain Layer]
    C[Data Layer] --> B
    
    subgraph Presentation
        A1[BLoCs]
        A2[Screens]
        A3[Widgets]
    end
    
    subgraph Domain
        B1[Entities]
        B2[Repositories Interfaces]
        B3[Use Cases]
    end
    
    subgraph Data
        C1[Models]
        C2[Mock Repositories]
        C3[Data Sources]
    end
```

### Layer Breakdown:
- **Domain Layer**: Contains business logic (Entities and Repository interfaces). It is completely independent of other layers.
- **Data Layer**: Implements Repository interfaces and handles data retrieval (Mock data for this showcase).
- **Presentation Layer**: Contains UI logic (BLoCs, Screens, and Widgets).

---

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev)
- **Language**: [Dart](https://dart.dev)
- **State Management**: [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- **Routing**: [go_router](https://pub.dev/packages/go_router)
- **Dependency Injection**: [get_it](https://pub.dev/packages/get_it)
- **Icons**: [flutter_svg](https://pub.dev/packages/flutter_svg)
- **Animations**: [lottie](https://pub.dev/packages/lottie), [shimmer](https://pub.dev/packages/shimmer)

---

## 🧪 Testing & Quality

We maintain high engineering standards with comprehensive unit tests:

```bash
# Run all unit tests
flutter test
```

---

## 🏁 Getting Started

1. **Clone the repository**:
   ```bash
   git clone https://github.com/inheritx-solutions/cycleverse.git
   ```
2. **Install dependencies**:
   ```bash
   flutter pub get
   ```
3. **Run the app**:
   ```bash
   flutter run
   ```

---

## 💼 Developed by Inheritx Solutions

At **Inheritx Solutions**, we specialize in building premium, scalable mobile applications. This project serves as a testament to our engineering capabilities and commitment to quality.

**Looking to build your next big thing?**  
[Contact Us](https://www.inheritx.com/contact-us/) | [Visit Website](https://www.inheritx.com)

---
Developed with ❤️ by the **Inheritx Solutions** Team.
© 2026 Inheritx Solutions. All rights reserved.
