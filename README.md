# ⚡ PokéDirectory - Technical Specification & Architecture

A modern iOS application built with **Swift**, **SwiftUI**, and **Feature-First Clean Architecture**.

---

## 🛠️ Technical Stack & Specs

- **Language**: Swift 5.9+ (Swift 6 Ready, Strict Concurrency compliant)
- **UI Framework**: SwiftUI (iOS 17.0+)
- **State Management**: `@Observable` Macro & `@MainActor`
- **Networking**: Native `URLSession` using `async/await` and parallel execution via `withThrowingTaskGroup`
- **Local Persistence**: `UserDefaults` accessed through protocol-oriented data source isolation
- **Dependency Injection**: Lightweight Service Locator pattern (`AppContainer`)
- **IDE & Tooling**: Xcode 16+

---

## 🏛️ Architecture: Feature-First Clean Architecture

The codebase enforces strict separation of concerns using **Clean Architecture** combined with a **Feature-First** modular organization. Inner layers maintain zero dependency on outer layers.

```text
┌────────────────────────────────────────────────────────────────────────┐
│                        PRESENTATION LAYER                              │
│   SwiftUI Views ──> ViewModels (@Observable) ──> ViewState Enums       │
└──────────────────────────────────┬─────────────────────────────────────┘
                                   │ Calls Use Cases
                                   ▼
┌────────────────────────────────────────────────────────────────────────┐
│                          DOMAIN LAYER                                  │
│   Use Cases (Interactors) ──> Protocols (Contracts) ──> Pure Entities  │
└──────────────────────────────────▲─────────────────────────────────────┘
                                   │ Implements Protocols
                                   │
┌──────────────────────────────────┴─────────────────────────────────────┘
│                           DATA LAYER                                   │
│   Repository ──> DTOs (Codable) ──> Data Sources (URLSession & Local)  │
└────────────────────────────────────────────────────────────────────────┘
```

### Layer Breakdown

1. **Domain Layer (Core Logic)**
   - **Entities**: Immutable, framework-agnostic Swift structs (`Pokemon`, `PokemonStat`).
   - **Interfaces**: Protocol definitions specifying repository contracts (`PokemonRepository`).
   - **Use Cases**: Encapsulated business operations (`FetchPokemonListUseCase`, `ToggleFavoritePokemonUseCase`).

2. **Data Layer (Data Access & Persistence)**
   - **DTOs**: `Codable` models reflecting remote API contracts (`PokemonDTO`, `PokemonListResponseDTO`).
   - **Data Sources**: `PokemonRemoteDataSource` (`URLSession`) and `PokemonLocalDataSource` (`UserDefaults`).
   - **Repositories**: `PokemonRepositoryImpl` maps DTOs to Domain Entities and coordinates caching/fetching strategies.

3. **Presentation Layer (User Interface & State)**
   - **ViewModels**: `@Observable` classes marked `@MainActor` managing state transitions.
   - **State**: Generic `ViewState<T>` enum (`idle`, `loading`, `success`, `error`) ensuring deterministic UI state handling.
   - **Views**: Declarative SwiftUI views structured by feature and sub-components.

---

## 📂 Directory Structure

```text
LearnSwift/
├── LearnSwiftApp.swift                    # Application Lifecycle & Container Initialization
├── ContentView.swift                      # Root Container View
├── Core/                                  # Shared Infrastructure & Foundation
│   ├── DI/
│   │   └── AppContainer.swift             # Centralized Dependency Injection Container
│   ├── Presentation/
│   │   └── States/
│   │       └── ViewState.swift            # Generic UI Execution State Enum
│   ├── Theme/
│   │   └── AppTheme.swift                 # Centralized Design Tokens & Color System
│   └── Views/
│       └── MainTabView.swift              # Tab-Based Navigation Shell
│
└── Features/                              # Feature Modules
    └── Pokemon/                           # Pokémon Module
        ├── Domain/
        │   ├── Entities/                  # Pure Domain Models
        │   ├── Interfaces/                # Repository Contracts
        │   └── UseCases/                  # Business Logic Use Cases
        ├── Data/
        │   ├── DTOs/                      # Codable API Transport Objects
        │   ├── DataSources/               # Remote & Local Data Clients
        │   └── Repositories/              # Repository Contracts Implementation
        └── Presentation/
            ├── ViewModels/                # MainActor @Observable ViewModels
            └── Views/                     # Declarative SwiftUI Screens & Reusable Components
                ├── Components/            # Feature Components (PokemonCardView, PokemonTypeBadge)
                ├── PokemonListView.swift  # List View Screen
                ├── PokemonDetailView.swift# Detail View Screen
                └── FavoritesView.swift    # Favorites Screen
```

---

## 🔄 Technical Concept Mapping (Flutter / Dart vs. Swift / SwiftUI)

| Architectural Layer / Concept | Swift / SwiftUI Implementation | Flutter / Dart Equivalent |
| :--- | :--- | :--- |
| **Domain Entity** | `struct Pokemon: Identifiable, Equatable` | `class Pokemon extends Equatable` |
| **Repository Contract** | `protocol PokemonRepository: Sendable` | `abstract class PokemonRepository` |
| **Use Case / Interactor** | `struct FetchPokemonListUseCase` | `class FetchPokemonListUseCase` |
| **Repository Implementation** | `final class PokemonRepositoryImpl` | `class PokemonRepositoryImpl` |
| **Local Data Source** | `UserDefaultsPokemonLocalDataSource` | `SharedPreferences` / `Hive` |
| **Remote Data Source** | `URLSession` (`async/await`) | `http` / `Dio` |
| **Data Transfer Object (DTO)**| `struct PokemonDTO: Codable` | `PokemonDto.fromJson(...)` |
| **ViewModel** | `@Observable class PokemonListViewModel` | `Cubit` / `Bloc` / `StateNotifier` |
| **UI Execution State** | `enum ViewState<T>: Equatable` | Sealed State Enums / Classes |
| **UI Components** | `struct View: View` | `Widget` (`StatelessWidget`) |
| **Dependency Injection** | `AppContainer.shared` | `GetIt` (`get_it` / `injectable`) |

---

## 🚀 Build & Execution

1. Open `LearnSwift.xcodeproj` in **Xcode 16+**.
2. Select an iOS Simulator (iOS 17.0+).
3. Press `Cmd + R` to build and run.

